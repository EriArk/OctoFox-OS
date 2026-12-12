#pragma once
#include <QObject>
#include <QSize>
#include <QTimer>
class QQuickWindow;

class DesktopSurface final : public QObject {
    Q_OBJECT
    Q_PROPERTY(bool available READ available CONSTANT)
    Q_PROPERTY(QString homeOutput READ homeOutput NOTIFY outputChanged)
    Q_PROPERTY(bool outputPreview READ outputPreview NOTIFY outputChanged)
public:
    QString homeOutput() const;
    bool outputPreview() const { return outputTimer_.isActive(); }
    Q_INVOKABLE void previewOutput(const QString &name);
    Q_INVOKABLE void confirmOutput(bool keep);
    explicit DesktopSurface(QObject *parent = nullptr);
    bool available() const;
    void attach(QQuickWindow *window);
    Q_INVOKABLE void update(bool raised, QSize margins, int sideMargin);
signals:
    void outputChanged();
private:
    void moveShell(const QString &name);
    QTimer outputTimer_;
    QString previousOutput_;
    QQuickWindow *shell_ = nullptr;
    QQuickWindow *top_ = nullptr;
    QQuickWindow *bottom_ = nullptr;
    QQuickWindow *left_ = nullptr;
    QQuickWindow *right_ = nullptr;
    int sideMargin_ = 0;
    QSize margins_;
    bool raised_ = false;
};
