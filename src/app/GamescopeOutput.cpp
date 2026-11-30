#include "GamescopeOutput.h"
#ifdef Q_OS_LINUX
#include <QSocketNotifier>
#include <xcb/xcb.h>
#include <cstdlib>
#include <memory>
#endif

GamescopeOutput::GamescopeOutput(bool watch) {
#ifdef Q_OS_LINUX
    if (!watch) return;
    int screenNumber = 0;
    // Use a separate connection so the shell never replaces Qt's root event mask.
    auto connection = std::shared_ptr<xcb_connection_t>(xcb_connect(nullptr, &screenNumber), xcb_disconnect);
    auto* display = connection.get();
    if (xcb_connection_has_error(display)) return;
    auto screens = xcb_setup_roots_iterator(xcb_get_setup(display));
    while (screenNumber-- > 0 && screens.rem) xcb_screen_next(&screens);
    if (!screens.rem) return;
    const auto root = screens.data->root;
    constexpr char name[] = "GAMESCOPE_DISPLAY_IS_EXTERNAL";
    auto* reply = xcb_intern_atom_reply(display, xcb_intern_atom(display, false, sizeof(name)-1, name), nullptr);
    if (!reply) return;
    const auto atom = reply->atom;
    std::free(reply);

    const uint32_t mask = XCB_EVENT_MASK_PROPERTY_CHANGE;
    xcb_change_window_attributes(display, root, XCB_CW_EVENT_MASK, &mask);
    auto refresh = [this, display, root, atom] {
        auto* value = xcb_get_property_reply(display, xcb_get_property(display, false, root, atom, XCB_ATOM_CARDINAL, 0, 1), nullptr);
        int next = -1;
        if (value && value->format == 32 && xcb_get_property_value_length(value) == 4)
            next = *static_cast<const uint32_t*>(xcb_get_property_value(value)) != 0;
        std::free(value);
        if (external_ != next) { external_ = next; emit outputChanged(); }
    };
    auto* socket = new QSocketNotifier(xcb_get_file_descriptor(display), QSocketNotifier::Read, this);
    auto drain = [connection, socket, atom, root, refresh] {
        // Reading the property can also move subsequent notifications into
        // XCB's own queue, where the socket notifier cannot see them.
        bool changed;
        do {
            changed = false;
            while (auto* event = xcb_poll_for_event(connection.get())) {
                if ((event->response_type & 0x7f) == XCB_PROPERTY_NOTIFY) {
                    const auto* property = reinterpret_cast<const xcb_property_notify_event_t*>(event);
                    changed |= property->window == root && property->atom == atom;
                }
                std::free(event);
            }
            if (changed) refresh();
        } while (changed);
        if (xcb_connection_has_error(connection.get())) socket->setEnabled(false);
    };
    connect(socket, &QSocketNotifier::activated, this, drain);
    refresh();
    drain();
#else
    Q_UNUSED(watch);
#endif
}
