#include "DesktopSurface.h"
#include <QQuickWindow>
#include <QScreen>
#include <QSettings>
#include <algorithm>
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
    const bool side = edge == Layer::AnchorLeft || edge == Layer::AnchorRight;
    const auto span = side ? Layer::Anchors(Layer::AnchorTop) | Layer::AnchorBottom
                           : Layer::Anchors(Layer::AnchorLeft) | Layer::AnchorRight;
    role->setAnchors(span | edge);
    role->setLayer(Layer::LayerBottom);
    role->setDesiredSize(side ? QSize(1, 0) : QSize(0, 1));
    role->setKeyboardInteractivity(Layer::KeyboardInteractivityNone);
    role->setActivateOnShow(false);
    QObject::connect(shell, &QWindow::screenChanged, window, &QWindow::setScreen);
    return window;
}
#endif

DesktopSurface::DesktopSurface(QObject *parent) : QObject(parent) {
    outputTimer_.setSingleShot(true);
    outputTimer_.setInterval(15000);
    connect(&outputTimer_, &QTimer::timeout, this, [this]{ confirmOutput(false); });
}

QString DesktopSurface::homeOutput() const {
    return shell_ && shell_->screen() ? shell_->screen()->name() : QString();
}

void DesktopSurface::moveShell(const QString &name) {
#ifdef OCTOFOX_LAYER_SHELL
    if (!shell_ || name.isEmpty()) return;
    for (auto *screen : QGuiApplication::screens()) {
        if (screen->name() != name) continue;
        // A layer surface's wl_output is chosen when its role is created.
        for (auto *window : {top_, bottom_, left_, right_, shell_}) {
            window->hide();
            Layer::get(window)->setScreen(screen);
            window->setScreen(screen);
            window->show();
        }
        emit outputChanged();
        return;
    }
#else
    Q_UNUSED(name);
#endif
}

void DesktopSurface::previewOutput(const QString &name) {
    if (!available() || outputPreview() || homeOutput() == name) return;
    previousOutput_ = homeOutput();
    moveShell(name);
    if (homeOutput() == name) outputTimer_.start();
    emit outputChanged();
}

void DesktopSurface::confirmOutput(bool keep) {
    outputTimer_.stop();
    if (!previousOutput_.isEmpty()) {
        if (keep) QSettings().setValue("desktop/homeOutput", homeOutput());
        else moveShell(previousOutput_);
    }
    previousOutput_.clear();
    emit outputChanged();
}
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
    left_ = reserveEdge(shell_, Layer::AnchorLeft);
    right_ = reserveEdge(shell_, Layer::AnchorRight);
    update(raised_, margins_, sideMargin_);
    top_->show();
    bottom_->show();
    left_->show();
    right_->show();
    shell_->show();
    auto restoreOutput = [this] {
        if (!outputPreview() && !QGuiApplication::screens().isEmpty()) {
            auto preferred = QSettings().value("desktop/homeOutput").toString();
            const auto screens = QGuiApplication::screens();
            if (std::none_of(screens.begin(), screens.end(), [&](QScreen *s){ return s->name() == preferred; }))
                preferred = QGuiApplication::primaryScreen()->name();
            moveShell(preferred);
        }
    };
    connect(qGuiApp, &QGuiApplication::screenAdded, this, [restoreOutput] { restoreOutput(); });
    connect(qGuiApp, &QGuiApplication::screenRemoved, this, [this, restoreOutput] {
        if (outputPreview()) confirmOutput(false);
        QTimer::singleShot(0, this, restoreOutput);
    });
    if (QSettings().contains("desktop/homeOutput")) restoreOutput();
#else
    Q_UNUSED(window);
#endif
}
void DesktopSurface::update(bool raised, QSize margins, int sideMargin) {
    sideMargin_ = sideMargin;
    raised_ = raised;
    margins_ = margins;
#ifdef OCTOFOX_LAYER_SHELL
    if (!shell_) return;
    auto *shellRole = Layer::get(shell_);
    shellRole->setKeyboardInteractivity(raised ? Layer::KeyboardInteractivityExclusive : Layer::KeyboardInteractivityOnDemand);
    const auto layer = raised ? Layer::LayerOverlay : Layer::LayerBottom;
    if (shellRole->layer() != layer) {
        // A static Settings page may have no damaged frame to commit a changed
        // layer. Remap the surface so a native authorization dialog can take focus.
        const bool mapped = shell_->isVisible();
        if (mapped) shell_->hide();
        shellRole->setLayer(layer);
        if (mapped) shell_->show();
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
    reserve(left_, qMax(1, sideMargin));
    reserve(right_, qMax(1, sideMargin));
#endif
}
