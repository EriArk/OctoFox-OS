#pragma once
#include <QObject>

class GamescopeOutput final : public QObject {
    Q_OBJECT
    Q_PROPERTY(int external READ external NOTIFY outputChanged)
public:
    explicit GamescopeOutput(bool watch);
    // Unknown until Gamescope publishes the active connector.
    int external() const { return external_; }
signals:
    void outputChanged();
private:
    int external_ = -1;
};
