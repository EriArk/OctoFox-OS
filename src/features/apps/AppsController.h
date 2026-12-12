#pragma once
#include "core/input/Action.h"
#include <QObject>
#include <QPointF>
#include <QProcess>
#include <QTimer>
#include <QVariantList>
#include <QSet>
#include <QUrl>
#include <functional>

namespace trainer {
class AppsController final : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantMap linuxSettings READ linuxSettings NOTIFY changed)
    Q_PROPERTY(QVariantMap desktopStatus READ desktopStatus NOTIFY changed)
    Q_PROPERTY(QVariantMap desktopDevices READ desktopDevices NOTIFY changed)
    Q_PROPERTY(QVariantMap workspace READ workspace NOTIFY changed)
    Q_PROPERTY(QString workspaceError READ workspaceError NOTIFY changed)
    Q_PROPERTY(QVariantList rows READ rows NOTIFY changed)
    Q_PROPERTY(QVariantList rail READ rail NOTIFY changed)
    Q_PROPERTY(QVariantList quickFolders READ quickFolders WRITE setQuickFolders NOTIFY changed)
    Q_PROPERTY(QString quickFolder READ quickFolder NOTIFY changed)
    Q_PROPERTY(QVariantList baseRail READ baseRail NOTIFY changed)
    Q_PROPERTY(QVariantList desktopFolders READ desktopFolders WRITE setDesktopFolders NOTIFY desktopFoldersChanged)
    Q_PROPERTY(int gridColumns MEMBER gridColumns_ NOTIFY gridColumnsChanged)
    Q_PROPERTY(int favoriteCapacity READ favoriteCapacity WRITE setFavoriteCapacity NOTIFY changed)
    Q_PROPERTY(QVariantMap menuTarget READ menuTarget NOTIFY changed)
    Q_PROPERTY(QVariantList menu READ menu NOTIFY changed)
    Q_PROPERTY(int focusIndex READ focusIndex NOTIFY changed)
    Q_PROPERTY(int menuIndex READ menuIndex NOTIFY changed)
    Q_PROPERTY(bool railFocused READ railFocused NOTIFY changed)
    Q_PROPERTY(bool desktopNavigation READ desktopNavigation WRITE setDesktopNavigation NOTIFY changed)
    Q_PROPERTY(int appSort READ appSort NOTIFY changed)
    Q_PROPERTY(bool canArrange READ canArrange NOTIFY changed)
    Q_PROPERTY(int scopeFocus READ scopeFocus NOTIFY changed)
    Q_PROPERTY(QString folderId READ folderId NOTIFY changed)
    Q_PROPERTY(QVariantList categories READ categories NOTIFY changed)
    Q_PROPERTY(QString search READ search NOTIFY changed)
    Q_PROPERTY(QString groupSource READ groupSource NOTIFY changed)
    Q_PROPERTY(QString desktopScope READ desktopScope WRITE setDesktopScope NOTIFY changed)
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
    Q_INVOKABLE bool hasDesktopId(const QString& id) const;
    QVariantList rows() const;
    QVariantList desktopFolders() const { return desktopFolders_; }
    void setDesktopFolders(const QVariantList& folders);
    QVariantMap linuxSettings() const { return linuxSettings_; }
    Q_INVOKABLE void systemSetting(const QString& page,const QString& op,const QString& target={},const QString& value={});
    QVariantMap desktopStatus() const { return desktopStatus_; }
    QVariantMap desktopDevices() const { return desktopDevices_; }
    QVariantMap workspace() const { return workspace_; }
    QString workspaceError() const { return workspaceError_; }
    Q_INVOKABLE void windowAction(const QString& action,const QString& target={},const QString& value={});
    QVariantList rail() const;
    QVariantList baseRail() const;
    QVariantList quickFolders() const { return quickFolders_; }
    QString quickFolder() const { return quickFolder_; }
    void setQuickFolders(const QVariantList&);
    Q_INVOKABLE bool closeQuickFolder();
    int favoriteCapacity() const { return favoriteCapacity_; }
    void setFavoriteCapacity(int);
    QVariantList menu() const;
    QVariantMap menuTarget() const;
    Q_INVOKABLE void pointerOptions(const QString& id,bool rail,QPointF scenePosition);

    int focusIndex() const{return railFocused_?railFocus_:focus_;}
    int menuIndex() const{return menuFocus_;}
    bool railFocused() const{return railFocused_;}
    int appSort() const { return appSort_; }
    bool canArrange() const;
    Q_INVOKABLE void cycleSort();
    Q_INVOKABLE void moveShortcut(QString source, QString target);
    int scopeFocus() const {return scopeFocus_;}
    QString folderId() const {return activeFolder_;}
    bool desktopNavigation() const { return desktopNavigation_; }
    void setDesktopNavigation(bool enabled);
    QVariantList categories() const;
    QString search() const { return search_; }
    QString groupSource() const { return groupSource_; }
    Q_INVOKABLE void editSearch();
    Q_INVOKABLE void applySearch(const QString& text);
    Q_INVOKABLE void groupApps(const QString& source, const QString& target);
    void acceptFolder(const QString& name);
    QString desktopScope() const {return desktopScope_;}
    void setDesktopScope(const QString&);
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
    Q_INVOKABLE void openDesktopId(const QString& id);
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
    std::function<bool(const QString&)> hasHomeShortcut;
    std::function<bool(const QVariantMap&)> toggleHomeShortcut;
    Q_INVOKABLE void showHidden();
    Q_INVOKABLE void showControls();
    Q_INVOKABLE void control(int index);
    void leave(bool preserveLocation=false);
signals:
    void logoutRequested();
    void workspaceToggleRequested();
    void pointerMenuAt(QPointF scenePosition);
    void keyboardEvent(QJsonObject packet);
    void changed();
    void gridColumnsChanged();
    void desktopFoldersChanged();
    void commandRequested(QJsonObject);
    void foregroundRequested();
    void webOpenFailed(QString message);
    void shipSignInRequired();
    void launchFailed(QString message);
    void shellRequested();
    void searchRequested(QString query);
    void folderRequested(QString title);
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
    QVariantList catalogue_,desktopFolders_;
    QString activeFolder_,quickFolder_;
    QVariantList quickFolders_;
    void openQuickFolder(const QString& id);
    QVariantList folderApps(const QVariantMap& folder) const;
    void enterFolder(const QString& id);
    QVariantMap linuxSettings_,desktopStatus_,desktopDevices_,workspace_,game_;
    QString workspaceError_;
    bool gameMinimized_=false;
    bool eligibleApp(const QString& id) const;
    void saveFolders(const QVariantList& folders);
    QVariantList appFolders_;
    int appSort_=0;
    QStringList appOrder_;
    QString search_, groupSource_, pendingFirst_, pendingSecond_;
    QString desktopScope_;
    int scopeFocus_=-1;
    bool desktopNavigation_=false;
    QSet<QString> favorites_,hiddenIds_,running_;
    QVariantList windowChoiceMenu_;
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
