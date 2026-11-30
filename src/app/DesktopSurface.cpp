#include "DesktopSurface.h"
#include <QQuickWindow>
#ifdef OCTOFOX_LAYER_SHELL
#include <LayerShellQt/Window>
#include <QGuiApplication>
using Layer = LayerShellQt::Window;

static QQuickWindow *reserveEdge(QQuickWindow *shell, Layer::Anchor edge) {
    auto *window = new QQuickWindow;
    window->QObject::setParent(shell);
    window->setScreen(shell->screen());
    window->setFlags(Qt::FramelessWindowHint | Qt::WindowTransparentForInput | Qt::WindowDoesNotAcceptFocus);
    window->setColor(Qt::transparent);
    auto *role = Layer::get(window);
    role->setScope(QStringLiteral("octofox-work-area"));
    role->setAnchors(Layer::Anchors(Layer::AnchorLeft) | Layer::AnchorRight | edge);
    role->setLayer(Layer::LayerBottom);
    role->setDesiredSize(QSize(0, 1));
    role->setKeyboardInteractivity(Layer::KeyboardInteractivityNone);
    role->setActivateOnShow(false);
    QObject::connect(shell, &QWindow::screenChanged, window, &QWindow::setScreen);
    return window;
}
#endif

DesktopSurface::DesktopSurface(QObject *parent) : QObject(parent) {}
bool DesktopSurface::available() const {
#ifdef OCTOFOX_LAYER_SHELL
    return qEnvironmentVariable("OCTOFOX_WINDOW_MANAGER") == "sway"
        && QGuiApplication::platformName() == "wayland" && !qEnvironmentVariableIsEmpty("SWAYSOCK");
#else
    return false;
#endif
}
void DesktopSurface::attach(QQuickWindow *window) {
#ifdef OCTOFOX_LAYER_SHELL
    if (!available()) return;
    shell_ = window;
    auto *role = Layer::get(window);
    role->setScope(QStringLiteral("octofox-home"));
    role->setAnchors(Layer::Anchors(Layer::AnchorLeft) | Layer::AnchorRight | Layer::AnchorTop | Layer::AnchorBottom);
    role->setExclusiveZone(-1);
    role->setDesiredSize(QSize(0, 0));
    role->setCloseOnDismissed(false);
    role->setKeyboardInteractivity(Layer::KeyboardInteractivityOnDemand);
    top_ = reserveEdge(shell_, Layer::AnchorTop);
    bottom_ = reserveEdge(shell_, Layer::AnchorBottom);
    update(raised_, margins_);
    top_->show();
    bottom_->show();
    shell_->show();
#else
    Q_UNUSED(window);
#endif
}
void DesktopSurface::update(bool raised, QSize margins) {
    raised_ = raised;
    margins_ = margins;
#ifdef OCTOFOX_LAYER_SHELL
    if (!shell_) return;
    auto *shellRole = Layer::get(shell_);
    shellRole->setKeyboardInteractivity(raised ? Layer::KeyboardInteractivityExclusive : Layer::KeyboardInteractivityOnDemand);
    const auto layer = raised ? Layer::LayerOverlay : Layer::LayerBottom;
    if (shellRole->layer() != layer) {
        shellRole->setLayer(layer);
        shell_->requestUpdate();
    }
    const auto reserve = [](QQuickWindow *edge, int extent) {
        auto *role = Layer::get(edge);
        if (role->exclusionZone() == extent) return;
        // A transparent reservation has no scene damage to trigger a Wayland
        // commit. Remapping this input-transparent strip commits the new zone.
        const bool mapped = edge->isVisible();
        if (mapped) edge->hide();
        role->setExclusiveZone(extent);
        if (mapped) edge->show();
    };
    reserve(top_, qMax(1, margins.width()));
    reserve(bottom_, qMax(1, margins.height()));
#endif
}
