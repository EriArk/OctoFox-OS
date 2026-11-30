#pragma once
#include <QObject>
#include <QSize>
class QQuickWindow;

class DesktopSurface final : public QObject {
    Q_OBJECT
    Q_PROPERTY(bool available READ available CONSTANT)
public:
    explicit DesktopSurface(QObject *parent = nullptr);
    bool available() const;
    void attach(QQuickWindow *window);
    Q_INVOKABLE void update(bool raised, QSize margins);
private:
    QQuickWindow *shell_ = nullptr;
    QQuickWindow *top_ = nullptr;
    QQuickWindow *bottom_ = nullptr;
    QSize margins_;
    bool raised_ = false;
};
