#pragma once
#include "core/input/Action.h"
#include <QObject>
#include <QProcess>
#include <QTimer>
#include <QVariantList>
#include <QSet>
#include <QUrl>
#include <functional>

namespace trainer {
class AppsController final : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantList rows READ rows NOTIFY changed)
    Q_PROPERTY(QVariantList rail READ rail NOTIFY changed)
    Q_PROPERTY(int gridColumns MEMBER gridColumns_ NOTIFY gridColumnsChanged)
    Q_PROPERTY(int favoriteCapacity READ favoriteCapacity WRITE setFavoriteCapacity NOTIFY changed)
    Q_PROPERTY(QVariantList menu READ menu NOTIFY changed)
    Q_PROPERTY(int focusIndex READ focusIndex NOTIFY changed)
    Q_PROPERTY(int menuIndex READ menuIndex NOTIFY changed)
    Q_PROPERTY(bool railFocused READ railFocused NOTIFY changed)
    Q_PROPERTY(bool hiddenView READ hiddenView NOTIFY changed)
    Q_PROPERTY(bool ready READ ready NOTIFY changed)
    Q_PROPERTY(QString status READ status NOTIFY changed)
    Q_PROPERTY(QString current READ current NOTIFY changed)
    Q_PROPERTY(QString currentName READ currentName NOTIFY changed)
    Q_PROPERTY(bool controlsOpen READ controlsOpen NOTIFY changed)
    Q_PROPERTY(int controlIndex READ controlIndex NOTIFY changed)
public:
    explicit AppsController(QObject* parent=nullptr);
    ~AppsController() override;
    void configure(const QString& directory,const QString& owner);
    void start(const QString& python,const QString& helper, bool desktop = false);
    void accept(const QJsonObject&); // Platform events, also usable by isolated test providers.
    void dispatch(Action,bool quick=false);
    std::function<QString()> launchGuard;
    std::function<QString()> webLaunchGuard;
    std::function<QString(const QString&)> launchManagedGame;
    void setGameState(const QVariantMap& game, bool minimized);
    bool hasDesktopId(const QString& id) const;
    QVariantList rows() const;
    QVariantList rail() const;
    int favoriteCapacity() const { return favoriteCapacity_; }
    void setFavoriteCapacity(int);
    QVariantList menu() const;
    int focusIndex() const{return railFocused_?railFocus_:focus_;}
    int menuIndex() const{return menuFocus_;}
    bool railFocused() const{return railFocused_;}
    bool hiddenView() const{return hidden_;}
    bool ready() const{return ready_;}
    bool hasRunningApps() const{return !running_.isEmpty() || !current_.isEmpty() || !launching_.isEmpty() || webPending_;}
    QString status() const{return status_;}
    QString current() const{return current_;}
    qint64 processId() const{return processId_;}
    QString currentName() const;
    QString openingTitle() const;
    bool controlsOpen() const{return controls_;}
    int controlIndex() const{return controlFocus_;}
    void openFile(const QString& url);
    bool openWebUrl(const QUrl& url);
    static inline const QString shipDesktopId = QStringLiteral("art.abysstail.octofox.ship-home.desktop");
    std::function<QString()> shipPlayer;
    bool takeShipLaunchKey(const QString& key);
    void openDesktopId(const QString& id);
    void watchInstaller(qint64 pid,const QString& title);
    void finishInstaller();
    void resumeInstaller();
    void keyboardCommand(const QJsonObject& packet) { send(packet); }
    Q_INVOKABLE void refresh();
    void focusRail() { railFocused_=true;normalize();emit changed(); }
    Q_INVOKABLE void select(int index,bool rail=false);
    Q_INVOKABLE void open(int index,bool rail=false);
    Q_INVOKABLE void options(int index,bool rail=false);
    Q_INVOKABLE void menuAction(int index);
    Q_INVOKABLE void showHidden();
    Q_INVOKABLE void showControls();
    Q_INVOKABLE void control(int index);
    void leave(bool preserveLocation=false);
signals:
    void keyboardEvent(QJsonObject packet);
    void changed();
    void gridColumnsChanged();
    void commandRequested(QJsonObject);
    void foregroundRequested();
    void webOpenFailed(QString message);
    void shipSignInRequired();
    void launchFailed(QString message);
    void shellRequested();
    void homeRequested();
private:
    void send(const QJsonObject&);
    void failLaunch(const QString& message);
    void normalize(const QString& preferredRailId={},const QString& preferredGridId={});
    int visibleFavoriteCount() const;
    bool persist(const QSet<QString>& favorites,const QSet<QString>& hidden);
    QVariantMap decorated(const QVariantMap&) const;
    QString selected() const;
    void launchDesktop(const QString& id, bool refreshCatalogue);
    QString shipLaunchKey_, shipLaunchPlayer_;
    QProcess process_;
    QTimer heartbeat_,webStartTimeout_;
    QUrl queuedWebUrl_;
    QByteArray buffer_;
    QVariantList catalogue_;
    QVariantMap game_;
    bool gameMinimized_=false;
    QSet<QString> favorites_,hiddenIds_,running_;
    QString preferences_,menuId_,current_,status_="Applications are available on Armada.",launching_,python_,helper_;
    int focus_=0,railFocus_=0,menuFocus_=0,controlFocus_=0;
    int gridColumns_=5;
    int favoriteCapacity_=10;
    qint64 processId_=0;
    bool desktop_=false;
    bool railFocused_=false,hidden_=false,ready_=false,controls_=false;
    bool webPending_=false;
};
}
