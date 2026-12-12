#include "AppsController.h"
#include <QDir>
#include <QUuid>
#include <QFile>
#include <QFileInfo>
#include <QSaveFile>
#include <QJsonDocument>
#include <QJsonArray>
#include <QJsonObject>
#include <QCryptographicHash>
#include <QUrl>
#include <algorithm>
#include <memory>
#include <QElapsedTimer>

namespace trainer {
AppsController::AppsController(QObject* parent):QObject(parent) {
    struct Recovery {int attempts=0;QElapsedTimer healthy;};
    const auto recovery=std::make_shared<Recovery>();
    webStartTimeout_.setSingleShot(true);webStartTimeout_.setInterval(15000);
    connect(&webStartTimeout_,&QTimer::timeout,this,[this]{
        if(!webPending_)return;webPending_=false;queuedWebUrl_=QUrl{};
        status_="Application connection did not become ready. Try again.";emit webOpenFailed(status_);emit changed();
    });
    heartbeat_.setInterval(500);
    connect(&heartbeat_,&QTimer::timeout,this,[this,recovery]{
        if(process_.state()==QProcess::NotRunning){start(python_,helper_,desktop_);return;}
        if(recovery->healthy.isValid() && recovery->healthy.elapsed()>30000)recovery->attempts=0;
        send({{"command","ping"}});
    });
    connect(this,&AppsController::commandRequested,this,&AppsController::send);
    connect(&process_,&QProcess::started,this,[this,recovery]{recovery->healthy.start();heartbeat_.start(500);});
    connect(&process_,&QProcess::readyReadStandardError,this,[this]{process_.readAllStandardError();});
    connect(&process_,&QProcess::readyReadStandardOutput,this,[this]{
        buffer_+=process_.readAllStandardOutput();
        if(buffer_.size()>2*1024*1024){process_.kill();return;}
        while(buffer_.contains('\n')) {
            const auto end=buffer_.indexOf('\n');const auto packet=QJsonDocument::fromJson(buffer_.left(end));buffer_.remove(0,end+1);
            if(packet.isObject())accept(packet.object());
        }
    });
    const auto lost=[this,recovery]{
        const bool foreground=!current_.isEmpty(), launching=!launching_.isEmpty(), web=webPending_, reconnectable=ready_||recovery->attempts>0;
        windowChoiceMenu_.clear(); desktopStatus_.clear(); linuxSettings_.clear(); desktopDevices_.clear(); workspace_.clear(); heartbeat_.stop();ready_=false;controls_=false;current_.clear();processId_=0;launching_.clear();
        status_="Application connection stopped. Open Apps again to reconnect.";
        if(reconnectable && !helper_.isEmpty() && recovery->attempts++<3) {
            status_="Reconnecting application controls…";heartbeat_.start(1500);
        }
        if(webPending_){webPending_=false;queuedWebUrl_=QUrl{};webStartTimeout_.stop();emit webOpenFailed(status_);}
        if(launching&&!foreground&&!web)emit launchFailed(status_);
        if(foreground)emit shellRequested();
        emit changed();
    };
    connect(&process_,&QProcess::finished,this,lost);
    connect(&process_,&QProcess::errorOccurred,this,[lost](QProcess::ProcessError error){if(error==QProcess::FailedToStart)lost();});
}
AppsController::~AppsController(){
    disconnect(&process_,nullptr,this,nullptr);
    heartbeat_.stop();webStartTimeout_.stop();process_.closeWriteChannel();
    if(process_.state()!=QProcess::NotRunning&&!process_.waitForFinished(500)){process_.kill();process_.waitForFinished(500);}
}
void AppsController::configure(const QString& directory,const QString& owner) {
    shipLaunchKey_.clear();preferences_.clear();favorites_.clear();hiddenIds_.clear();appFolders_.clear();appOrder_.clear();appSort_=0;leave();
    if(!owner.isEmpty()&&!directory.isEmpty()) {
        const auto key=QString::fromLatin1(QCryptographicHash::hash(owner.toUtf8(),QCryptographicHash::Sha256).toHex());
        preferences_=QDir(directory).filePath("apps/"+key+".json");
        QFile file(preferences_);
        if(file.exists()) {
            if(file.size()>1024*1024||!file.open(QIODevice::ReadOnly))status_="Could not read your application preferences.";
            else {
                const auto object=QJsonDocument::fromJson(file.readAll()).object();
                if(object["version"].toInt()!=1)status_="Application preferences need recovery.";
                else {
                    appSort_=std::clamp(object["appSort"].toInt(),0,2);
                    for (const auto& id:object["appOrder"].toArray()) if (id.isString()) appOrder_<<id.toString();
                    appFolders_=object["appFolders"].toArray().toVariantList();
                    for(const auto& value:object["favorites"].toArray())favorites_.insert(value.toString());
                    for(const auto& value:object["hidden"].toArray())hiddenIds_.insert(value.toString());
                }
            }
        }
    }
    normalize();emit changed();
}
void AppsController::start(const QString& python,const QString& helper, bool desktop) {
    if(process_.state()!=QProcess::NotRunning)return;
    python_=python;helper_=helper;
    buffer_.clear();status_="Loading applications…";
    desktop_=desktop;
    QStringList arguments{helper};
    if (desktop_) arguments.append("--desktop");
    process_.start(python,arguments);emit changed();
}
void AppsController::failLaunch(const QString& message) {
    status_=message;emit launchFailed(message);emit changed();
}
bool AppsController::takeShipLaunchKey(const QString& key) {
    if(key.isEmpty() || key!=shipLaunchKey_)return false;
    shipLaunchKey_.clear();
    return shipPlayer && !shipLaunchPlayer_.isEmpty() && shipPlayer()==shipLaunchPlayer_;
}
void AppsController::send(const QJsonObject& packet) {
    if(process_.state()!=QProcess::Running)return;
    if(process_.bytesToWrite()>65536){process_.kill();return;}
    auto message=packet;
    if(message["command"]=="launch" && message["id"]==shipDesktopId){
        shipLaunchKey_=QUuid::createUuid().toString(QUuid::WithoutBraces);
        message["ship_key"]=shipLaunchKey_;
    }
    process_.write(QJsonDocument(message).toJson(QJsonDocument::Compact)+'\n');
}
void AppsController::systemSetting(const QString& page,const QString& op,const QString& target,const QString& value) {
    if (ready_) emit commandRequested({{"command","linux-settings"},{"page",page},{"op",op},{"target",target},{"value",value}});
}
void AppsController::windowAction(const QString& action,const QString& target,const QString& value) {
    if (workspace_.isEmpty() || !ready_) return;
    workspaceError_.clear();
    emit commandRequested({{"command","workspace"},{"action",action},{"target",target},{"value",value}});
}
void AppsController::accept(const QJsonObject& packet) {
    const auto previous=railFocused_?selected():QString{};
    const auto previousGrid=railFocused_?QString{}:selected();
    const auto event=packet["event"].toString();
    if(event=="desktop-status"){desktopStatus_=packet["state"].toObject().toVariantMap();emit changed();return;}
    if(event=="desktop-devices") {desktopDevices_=packet["devices"].toObject().toVariantMap();emit changed();return;}
    if(event=="workspace-toggle") {
        if (workspace_.value("mode") == "workspace") emit workspaceToggleRequested();
        return;
    }
    if(event=="logout-requested" && !workspace_.isEmpty()) {emit logoutRequested();return;}
    if(event=="linux-settings") {linuxSettings_=packet["state"].toObject().toVariantMap();emit changed();return;}
    if(event=="workspace") {workspace_=packet["layout"].toObject().toVariantMap();emit changed();return;}
    if(event=="workspace-error") {workspaceError_=packet["message"].toString();emit changed();return;}
    if(event=="catalogue") {
        catalogue_.clear();QSet<QString> ids;
        for(const auto& value:packet["rows"].toArray()) {
            const auto row=value.toObject().toVariantMap();const auto id=row.value("id").toString();
            if(id.isEmpty()||ids.contains(id)||row.value("name").toString().isEmpty())continue;
            ids.insert(id);catalogue_.append(row);
        }
        std::sort(catalogue_.begin(),catalogue_.end(),[](const QVariant& a,const QVariant& b){return QString::localeAwareCompare(a.toMap()["name"].toString(),b.toMap()["name"].toString())<0;});
    } else if(event.startsWith("keyboard")) {controls_=false;emit keyboardEvent(packet);}
    else if(event=="ready") {
        ready_=true;status_.clear();
        if(!queuedWebUrl_.isEmpty()){
            const auto url=queuedWebUrl_;queuedWebUrl_=QUrl{};webStartTimeout_.stop();
            const auto error=webLaunchGuard?webLaunchGuard():launchGuard?launchGuard():QString{};
            if(!error.isEmpty()){webPending_=false;status_=error;emit webOpenFailed(error);}
            else emit commandRequested({{"command","open-url"},{"url",url.toString(QUrl::FullyEncoded)}});
        }
    }
    else if(event=="state") {
        running_.clear();for(const auto& value:packet["running"].toArray())running_.insert(value.toString());
        current_=packet["current"].toString();launching_=packet["launching"].toString();
        if(current_.isEmpty())controls_=false;
    } else if(event=="foreground") {webPending_=false;launching_.clear();status_.clear();current_=packet["id"].toString();processId_=packet["pid"].toVariant().toLongLong();controls_=false;emit foregroundRequested();}
    else if(event=="shell") {current_.clear();processId_=0;controls_=false;emit shellRequested();}
    else if(event=="controls") {controls_=true;controlFocus_=0;emit keyboardEvent({{"event","keyboard-closed"}});}
    else if(event=="action") {
        const auto name=packet["action"].toString();
        if(name=="confirm")control(controlFocus_);
        else if(name=="back"||name=="home")control(0);
        else if(name=="left"||name=="up")controlFocus_=std::max(0,controlFocus_-1);
        else if(name=="right"||name=="down")controlFocus_=std::min(2,controlFocus_+1);
    } else if(event=="error"){
        launching_.clear();status_=packet["message"].toString();
        if(webPending_){webPending_=false;queuedWebUrl_=QUrl{};webStartTimeout_.stop();emit webOpenFailed(status_);}
        else if(!current_.isEmpty())emit commandRequested({{"command","controls"}});
        else emit launchFailed(status_);
    }
    normalize(previous,previousGrid);emit changed();
}
QVariantMap AppsController::decorated(const QVariantMap& source) const {
    auto row=source;const auto id=row["id"].toString();row["favorite"]=favorites_.contains(id);
    row["hidden"]=hiddenIds_.contains(id);row["running"]=running_.contains(id)||current_==id;row["launching"]=launching_==id;
    row["minimized"]=source.value("workspaceWindow").toBool() ? source.value("minimized").toBool() : row["running"].toBool() && current_!=id;
    if(!game_.isEmpty() && row["gameId"]==game_["gameId"]) {row["running"]=true;row["minimized"]=gameMinimized_;}
    return row;
}
void AppsController::setGameState(const QVariantMap& game,bool minimized) {
    if(game_==game && gameMinimized_==minimized)return;
    game_=game;gameMinimized_=minimized;normalize();emit changed();
}
bool AppsController::hasDesktopId(const QString& id) const {
    for(const auto& value:catalogue_)if(value.toMap()["id"]==id)return true;
    return false;
}
namespace {
// Only freedesktop main categories become sections, excluding toolkit/vendor tags.
const QMap<QString,QString> appCategories{
    {"AudioVideo","Sound & video"},{"Audio","Audio"},{"Video","Video"},{"Development","Development"},
    {"Education","Education"},{"Game","Games"},{"Graphics","Graphics"},{"Network","Internet"},
    {"Office","Office"},{"Science","Science"},{"Settings","Settings"},{"System","System"},
    {"Utility","Utilities"},{"Other","Other"}
};
QStringList categoryKeys(const QVariantMap& row) {
    QStringList result;
    for (const auto& key : row["categories"].toStringList())
        if (appCategories.contains(key) && !result.contains(key)) result.append(key);
    if (result.isEmpty()) result.append("Other");
    return result;
}
bool listedApp(const QString& id) {
    return id!="org.traineros.bazaar-preview.desktop" && id!="org.traineros.bazaar-island.desktop"
        && id!="org.traineros.bazaar-station.desktop";
}
}
void AppsController::setDesktopNavigation(bool enabled) {
    if (desktopNavigation_==enabled) return;
    desktopNavigation_=enabled;
    if (!enabled) {
        search_.clear(); groupSource_.clear(); pendingFirst_.clear(); pendingSecond_.clear();
        if (activeFolder_.startsWith("folder:apps:")) activeFolder_.clear();
        desktopScope_.clear(); scopeFocus_=-1;
    }
    normalize(); emit changed();
}
QVariantList AppsController::categories() const {
    if (!desktopNavigation_) return {};
    QMap<QString,int> counts;
    for (const auto& item: catalogue_) {
        const auto row=item.toMap();
        const auto id=row["id"].toString();
        if (!listedApp(id) || hiddenIds_.contains(id)) continue;
        for (const auto& key: categoryKeys(row)) ++counts[key];
    }
    QVariantList result;
    for (auto i=counts.cbegin();i!=counts.cend();++i)
        result.append(QVariantMap{{"id","category:"+i.key()},{"name",appCategories.value(i.key())},
                                 {"count",i.value()},{"icon","boxes"}});
    return result;
}
void AppsController::editSearch() {
    if (desktopNavigation_) emit searchRequested(search_);
}
void AppsController::applySearch(const QString& text) {
    if (!desktopNavigation_) return;
    const auto previous=selected();
    search_=text.trimmed().left(100);
    scopeFocus_=-1; railFocused_=false; focus_=0;
    normalize({},previous); emit changed();
}
bool AppsController::eligibleApp(const QString& id) const {
    if (!listedApp(id) || hiddenIds_.contains(id)) return false;
    for (const auto& value:catalogue_) {
        const auto row=value.toMap();
        if (row["id"]==id) return !row["groupChild"].toBool() && !id.startsWith("window:");
    }
    return false;
}
void AppsController::saveFolders(const QVariantList& next) {
    const auto before=appFolders_;
    appFolders_=next;
    if (!persist(favorites_,hiddenIds_)) appFolders_=before;
    else { activeFolder_.clear(); desktopScope_.clear(); search_.clear(); focus_=0; }
    normalize(); emit changed();
}
void AppsController::groupApps(const QString& source,const QString& target) {
    if (!desktopNavigation_ || hidden_) return;
    if (!eligibleApp(source) || source==target) { groupSource_.clear(); emit changed(); return; }
    const auto app=source;
    groupSource_.clear();
    auto folders=appFolders_;
    for (auto& item:folders) {
        auto folder=item.toMap();
        if (folder["id"]!=target) continue;
        auto members=folder["members"].toStringList();
        if (!members.contains(app)) {
            members.append(app); folder["members"]=members; item=folder;
            saveFolders(folders);
        } else emit changed();
        return;
    }
    if (!eligibleApp(target)) { emit changed(); return; }
    pendingFirst_=target; pendingSecond_=app;
    QStringList names;
    for (const auto& item:catalogue_) {
        const auto row=item.toMap();
        if (row["id"]==target || row["id"]==app) names.append(row["name"].toString().left(28));
    }
    emit changed();
    emit folderRequested("New Apps folder · "+names.join(" + "));
}
void AppsController::acceptFolder(const QString& name) {
    const auto first=pendingFirst_, second=pendingSecond_;
    pendingFirst_.clear(); pendingSecond_.clear();
    if (!desktopNavigation_ || name.trimmed().isEmpty() || !eligibleApp(first) || !eligibleApp(second)) return;
    auto next=appFolders_;
    next.prepend(QVariantMap{{"id","folder:apps:"+QUuid::createUuid().toString(QUuid::WithoutBraces)},
        {"folder",true},{"icon","folder"},{"name",name.trimmed().left(48)},{"members",QStringList{first,second}}});
    saveFolders(next);
}
void AppsController::setDesktopFolders(const QVariantList& folders) {
    if (desktopFolders_ == folders) return;
    const auto previous = selected();
    desktopFolders_ = folders;
    if (std::none_of(folders.cbegin(), folders.cend(), [this](const QVariant& value) {
        return value.toMap().value("id").toString() == activeFolder_;
    }) && !activeFolder_.startsWith("folder:apps:")) activeFolder_.clear();
    normalize({},previous);
    emit desktopFoldersChanged();
    emit changed();
}
void AppsController::enterFolder(const QString& id) {
    const QString previous = activeFolder_;
    search_.clear();
    activeFolder_ = id;
    focus_ = 0;
    railFocused_ = false;
    menuId_.clear();
    normalize({},id.isEmpty() ? previous : QString());
    emit changed();
}
void AppsController::setDesktopScope(const QString& scope) {
    if((scope==desktopScope_ && activeFolder_.isEmpty() && scopeFocus_<0 && search_.isEmpty()) || (!scope.isEmpty() && scope!="running" && scope!="pinned" && !(desktopNavigation_ && scope.startsWith("category:") && appCategories.contains(scope.mid(9)))))return;
    search_.clear();desktopScope_=scope;scopeFocus_=-1;focus_=0;railFocused_=false;activeFolder_.clear();hidden_=false;
    emit changed();
}
bool AppsController::canArrange() const {
    return desktopNavigation_ && !hidden_ && desktopScope_.isEmpty() && search_.isEmpty()
        && (activeFolder_.isEmpty() || activeFolder_.startsWith("folder:apps:")) && groupSource_.isEmpty();
}
void AppsController::cycleSort() {
    if (!desktopNavigation_ || desktopScope_=="running" || desktopScope_=="pinned") return;
    const auto id=selected();
    const int before=appSort_;
    appSort_=(appSort_+1)%3;
    if (!persist(favorites_,hiddenIds_)) appSort_=before;
    normalize({},id);
    emit changed();
}
void AppsController::moveShortcut(QString source, QString target) {
    if (!canArrange() || source==target || !eligibleApp(source) || !eligibleApp(target)) return;
    QStringList order;
    for (const auto& item:rows()) {
        const auto row=item.toMap();
        if (!row["folder"].toBool()) order<<row["id"].toString();
    }
    if (!order.contains(source) || !order.contains(target)) return;
    order.move(order.indexOf(source),order.indexOf(target));
    const auto before=appOrder_;
    const auto groups=appFolders_;
    const int sort=appSort_;
    appSort_=2;
    if (activeFolder_.isEmpty()) {
        for (const auto& id:appOrder_) if (!order.contains(id)) order<<id;
        appOrder_=order;
    } else {
        for (auto& item:appFolders_) {
            auto group=item.toMap();
            if (group["id"]!=activeFolder_) continue;
            for (const auto& id:group["members"].toStringList()) if (!order.contains(id)) order<<id;
            group["members"]=order;
            item=group;
        }
    }
    if (!persist(favorites_,hiddenIds_)) { appSort_=sort; appOrder_=before; appFolders_=groups; }
    normalize({},source);
    emit changed();
}
QVariantList AppsController::rows() const {
    const auto matches=[this](const QVariantMap& row){
        return search_.isEmpty() || row["name"].toString().contains(search_,Qt::CaseInsensitive)
            || row["description"].toString().contains(search_,Qt::CaseInsensitive);
    };
    if((desktopScope_=="running" || desktopScope_=="pinned") && !hidden_) {
        QVariantList result;
        for(const auto& item:baseRail()){
            if(item.toMap().value("folder").toBool())continue;
            const auto row=item.toMap();
            if(!matches(row))continue;
            if(desktopScope_=="running" ? row["running"].toBool() || row["launching"].toBool() : row["railPinned"].toBool())result.append(row);
        }
        return result;
    }
    QVariantList result;
    QStringList members;
    const bool inside = !hidden_ && !activeFolder_.isEmpty();
    const auto folders=desktopNavigation_ ? appFolders_+desktopFolders_ : desktopFolders_;
    for (const auto& value : folders) {
        const auto folder = value.toMap();
        if (hidden_ || !desktopScope_.isEmpty()) break;
        if (!inside) {
            if (matches(folder)) result.append(folder);
        } else if (folder.value("id").toString() == activeFolder_) {
            members = folder.value("members").toStringList();
            result.append(QVariantMap{{"id","folder:back"},{"name",tr("All applications")},{"icon","go-previous"},{"folder",true},{"folderTitle",folder["name"]}});
        }
    }
    const auto firstApp=result.size();
    for (const auto& value : catalogue_) {
        const auto row = value.toMap();
        const auto id = row.value("id").toString();
        if (!listedApp(id) || !matches(row)) continue;
        if (desktopScope_.startsWith("category:") && !categoryKeys(row).contains(desktopScope_.mid(9))) continue;
        if (hiddenIds_.contains(id)==hidden_ && (!inside || members.contains(id))) result.append(decorated(row));
    }
    if (desktopNavigation_ && appSort_==1) std::reverse(result.begin()+firstApp,result.end());
    if (desktopNavigation_ && appSort_==2) {
        const auto& order=inside ? members : appOrder_;
        QHash<QString,int> rank;
        for (int i=0;i<order.size();++i) rank.insert(order.at(i),i);
        const auto index=[&](const QVariant& entry){return rank.value(entry.toMap()["id"].toString(),order.size());};
        std::stable_sort(result.begin()+firstApp,result.end(),[&](const QVariant& a,const QVariant& b){return index(a)<index(b);});
    }
    return result;
}
void AppsController::setQuickFolders(const QVariantList& folders) {
    if(quickFolders_==folders)return;
    const auto previous=railFocused_?selected():QString{};
    quickFolders_=folders;
    normalize(previous);
    emit changed();
}
QVariantList AppsController::folderApps(const QVariantMap& folder) const {
    QVariantList result;
    for(const auto& id:folder.value("members").toStringList()) {
        if(hiddenIds_.contains(id))continue;
        for(const auto& value:catalogue_) {
            const auto row=value.toMap();
            if(row.value("id")==id && !row.value("groupChild").toBool()) {
                result.append(decorated(row));break;
            }
        }
    }
    return result;
}
void AppsController::openQuickFolder(const QString& id) {
    quickFolder_=id;
    railFocused_=true;railFocus_=0;
    normalize();emit changed();
}
bool AppsController::closeQuickFolder() {
    if(quickFolder_.isEmpty())return false;
    const auto previous=quickFolder_;
    quickFolder_.clear();
    normalize(previous);emit changed();return true;
}
QVariantList AppsController::rail() const {
    if(!quickFolder_.isEmpty()) {
        for(const auto& value:quickFolders_)
            if(value.toMap().value("id")==quickFolder_)return folderApps(value.toMap());
        return {};
    }
    return baseRail();
}
QVariantList AppsController::baseRail() const {
    QVariantList result;QSet<QString> pinned;
    for(const auto& value:catalogue_) {
        const auto id=value.toMap()["id"].toString();
        if(favorites_.contains(id)&&(!hiddenIds_.contains(id)||decorated(value.toMap())["running"].toBool())&&pinned.size()<favoriteCapacity_) {
            auto row=decorated(value.toMap());row["railPinned"]=true;result.append(row);pinned.insert(id);
        }
    }
    for(const auto& value:quickFolders_) {
        auto folder=value.toMap();
        if(folderApps(folder).isEmpty())continue;
        folder["railPinned"]=true;
        result.append(folder);
    }
    for(const auto& value:catalogue_) {
        const auto id=value.toMap()["id"].toString();
        if(!value.toMap().value("groupChild").toBool() && (decorated(value.toMap())["running"].toBool()||launching_==id)&&!pinned.contains(id)) {
            auto row=decorated(value.toMap());row["railPinned"]=false;result.append(row);
        }
    }
    if(!game_.isEmpty() && std::none_of(result.cbegin(),result.cend(),[&](const QVariant& row){return row.toMap()["gameId"]==game_["gameId"];})) {
        auto row=decorated(game_);row["railPinned"]=false;result.append(row);
    }
    QSet<QString> games;
    result.erase(std::remove_if(result.begin(),result.end(),[&](const QVariant& value){
        const auto id=value.toMap()["gameId"].toString();if(id.isEmpty())return false;
        if(games.contains(id))return true;games.insert(id);return false;
    }),result.end());
    return result;
}
int AppsController::visibleFavoriteCount() const {
    int count=0;for(const auto& value:catalogue_) {
        const auto id=value.toMap()["id"].toString();
        if(favorites_.contains(id)&&!hiddenIds_.contains(id))++count;
    }return count;
}
void AppsController::setFavoriteCapacity(int value) {
    value=std::max(0,value);if(value==favoriteCapacity_)return;
    const auto previous=railFocused_?selected():QString{};
    favoriteCapacity_=value;normalize(previous);emit changed();
}
QString AppsController::openingTitle() const {
    if (webPending_) return QStringLiteral("Browser");
    if (launching_.isEmpty()) return {};
    if (launching_ == "@file") return QStringLiteral("File");
    for (const auto& value : catalogue_) {
        const auto row = value.toMap();
        if (row["id"] == launching_) return row.value("name", launching_).toString();
    }
    return QStringLiteral("Application");
}
QString AppsController::currentName() const {for(const auto& v:catalogue_)if(v.toMap()["id"]==current_)return v.toMap()["name"].toString();return "Application";}
QString AppsController::selected() const{return (railFocused_?rail():rows()).value(railFocused_?railFocus_:focus_).toMap()["id"].toString();}
void AppsController::normalize(const QString& preferredRailId,const QString& preferredGridId){
    const auto grid=rows();
    for(int i=0;!preferredGridId.isEmpty()&&i<grid.size();++i)if(grid[i].toMap()["id"]==preferredGridId){focus_=i;break;}
    focus_=std::clamp(focus_,0,std::max(0,int(rows().size())-1));
    if(!quickFolder_.isEmpty() && rail().isEmpty())quickFolder_.clear();
    const auto items=rail();
    for(int i=0;!preferredRailId.isEmpty()&&i<items.size();++i)if(items[i].toMap()["id"].toString()==preferredRailId){railFocus_=i;break;}
    railFocus_=std::clamp(railFocus_,0,std::max(0,int(items.size())-1));if(items.isEmpty())railFocused_=false;
}
void AppsController::openFile(const QString& url) {
    if(!ready_){failLaunch("Application controls are unavailable. Open Apps to reconnect.");return;}
    if(!launching_.isEmpty())return;
    if(launchGuard){const auto error=launchGuard();if(!error.isEmpty()){failLaunch(error);return;}}
    launching_="@file";status_.clear();emit changed();emit commandRequested({{"command","open-file"},{"url",url}});
}
bool AppsController::openWebUrl(const QUrl& url) {
    if(webPending_||!launching_.isEmpty()||!url.isValid()||url.scheme()!="https"||url.host().isEmpty()||!url.userInfo().isEmpty())return false;
    if(webLaunchGuard || launchGuard){const auto error=webLaunchGuard?webLaunchGuard():launchGuard();if(!error.isEmpty()){status_=error;emit changed();return false;}}
    if(!ready_){
        if(python_.isEmpty()||helper_.isEmpty())return false;
        webPending_=true;queuedWebUrl_=url;webStartTimeout_.start();refresh();return true;
    }
    webPending_=true;status_.clear();emit commandRequested({{"command","open-url"},{"url",url.toString(QUrl::FullyEncoded)}});emit changed();return true;
}
void AppsController::watchInstaller(qint64 pid,const QString& title) {
    if(ready_&&pid>1)emit commandRequested({{"command","watch-installer"},{"pid",QString::number(pid)},{"title",title.left(96)}});
}
void AppsController::finishInstaller() {emit commandRequested({{"command","finish-installer"}});}
void AppsController::resumeInstaller() {emit commandRequested({{"command","resume-installer"}});}
void AppsController::refresh(){
    if(process_.state()==QProcess::NotRunning&&!helper_.isEmpty()){heartbeat_.stop();start(python_,helper_,desktop_);return;}
    emit commandRequested({{"command","refresh"}});
}
void AppsController::select(int index,bool rail){const auto list=rail?this->rail():rows();if(index<0||index>=list.size())return;railFocused_=rail;(rail?railFocus_:focus_)=index;emit changed();}
void AppsController::openDesktopId(const QString& id) {
    if(id.isEmpty()||!launching_.isEmpty())return;
    for(const auto& value:catalogue_)if(value.toMap()["id"]==id && !value.toMap()["gameId"].toString().isEmpty()) {
        const auto error=launchManagedGame?launchManagedGame(value.toMap()["gameId"].toString()):QString("Game controls are unavailable.");
        if(!error.isEmpty())failLaunch(error);return;
    }
    launchDesktop(id,true);
}
void AppsController::launchDesktop(const QString& id,bool refreshCatalogue) {
    if(launchGuard){const auto error=launchGuard();if(!error.isEmpty()){failLaunch(error);return;}}
    if(id==shipDesktopId){
        shipLaunchPlayer_=shipPlayer?shipPlayer():QString();
        if(shipLaunchPlayer_.isEmpty()){emit shipSignInRequired();return;}
    }
    if(!ready_){failLaunch("Application controls are unavailable. Open Apps to reconnect.");return;}
    launching_=id;status_.clear();emit changed();
    if(refreshCatalogue)emit commandRequested({{"command","refresh"}});
    emit commandRequested({{"command","launch"},{"id",id}});
}
void AppsController::open(int index,bool rail) {
    if(index<0||index>=(rail?this->rail():rows()).size())return;
    select(index,rail);const auto id=selected();if(id.isEmpty()||!launching_.isEmpty())return;
    if (!rail && !groupSource_.isEmpty()) {groupApps(groupSource_,id); return;}
    if (rail && id.startsWith("folder:")) { openQuickFolder(id); return; }
    if (!rail && id.startsWith("folder:")) { enterFolder(id=="folder:back" ? QString() : id); return; }
    const auto game=(rail?this->rail():rows())[index].toMap()["gameId"].toString();
    if(!game.isEmpty()) {
        const auto error=launchManagedGame?launchManagedGame(game):QString("Game controls are unavailable.");
        if(!error.isEmpty())failLaunch(error);return;
    }
    const auto choices=(rail?this->rail():rows())[index].toMap()["windowChoices"].toList();
    if((rail || !desktopScope_.isEmpty()) && choices.size()>1) {
        windowChoiceMenu_=choices;
        menuId_=id;menuFocus_=0;emit changed();return;
    }
    launchDesktop(id,false);
}
void AppsController::options(int index,bool rail){if(index<0||index>=(rail?this->rail():rows()).size())return;select(index,rail);windowChoiceMenu_.clear();menuId_=selected();menuFocus_=0;emit changed();}
QVariantMap AppsController::menuTarget() const {
    if (menuId_.isEmpty()) return {};
    for (const auto& entry : railFocused_ ? rail() : rows()) {
        const auto row = entry.toMap();
        if (row.value("id").toString() == menuId_) return row;
    }
    return {};
}
void AppsController::pointerOptions(const QString& id,bool dock,QPointF scenePosition) {
    const auto entries = dock ? rail() : rows();
    for (int i = 0; i < entries.size(); ++i) {
        if (entries.at(i).toMap().value("id").toString() == id) {
            options(i,dock);
            emit pointerMenuAt(scenePosition);
            return;
        }
    }
}
QVariantList AppsController::menu() const {
    if(menuId_.isEmpty())return {};
    if(!windowChoiceMenu_.isEmpty())return windowChoiceMenu_;
    if(menuId_.startsWith("folder:"))return {QVariantMap{{"label",tr("Open")}},QVariantMap{{"label",tr("Back")}}};
    if(menuId_.startsWith("window:"))return {QVariantMap{{"label",tr("Close window")}},QVariantMap{{"label",tr("Back")}}};
    if(menuId_.startsWith("game:"))return {QVariantMap{{"label","Back"}}};
    QVariantList items{QVariantMap{{"label",favorites_.contains(menuId_)?"Remove favorite":visibleFavoriteCount()>=favoriteCapacity_?"Favorites full - remove one":"Add to favorites"}},
            QVariantMap{{"label",hiddenIds_.contains(menuId_)?"Show in Apps":"Hide from Apps"}},
            QVariantMap{{"label",hidden_?"All applications":"Hidden applications"}}};
    if (desktopNavigation_ && !railFocused_ && eligibleApp(menuId_)) {
        if(hasHomeShortcut && toggleHomeShortcut) {
            if(favorites_.contains(menuId_) || visibleFavoriteCount()<favoriteCapacity_)
                items[0]=QVariantMap{{"label",favorites_.contains(menuId_)?tr("Unpin from Quick Apps"):tr("Pin to Quick Apps")}};
            items.append(QVariantMap{{"label",hasHomeShortcut(menuId_)?tr("Unpin from Home"):tr("Pin to Home")},{"action","home-pin"}});
        }
        items.append(QVariantMap{{"label",tr("Group with…")},{"action","group"}});
        if (activeFolder_.startsWith("folder:apps:"))
            items.append(QVariantMap{{"label",tr("Remove from folder")},{"action","ungroup"}});
    }
    if (!railFocused_ && canArrange() && eligibleApp(menuId_)) {
        const auto list=rows();
        for (int d:{-1,1}) {
            const auto id=list.value(focus_+d).toMap()["id"].toString();
            if (eligibleApp(id)) items.append(QVariantMap{{"label",d<0?tr("Move earlier"):tr("Move later")},{"action","move"},{"target",id}});
        }
    }
    if (running_.contains(menuId_) && menuId_ != "art.abysstail.octofox.ship-home.desktop"
        && menuId_ != "traineros-pc-installer") {
        for (const auto& entry : catalogue_) {
            const auto row = entry.toMap();
            if (row["id"] == menuId_ && row["gameId"].toString().isEmpty()) {
                if (!workspace_.isEmpty() && row.value("newWindow").toBool())
                    items.append(QVariantMap{{"label",tr("New window")},{"action","new-window"}});
                items.append(QVariantMap{{"label",tr("Close window")},{"action","close"}});
                break;
            }
        }
    }
    items.append(QVariantMap{{"label",tr("Back")}});
    return items;
}
bool AppsController::persist(const QSet<QString>& favorites,const QSet<QString>& hidden) {
    if(preferences_.isEmpty()) {status_="Choose a Trainer to save application preferences.";return false;}
    QDir().mkpath(QFileInfo(preferences_).absolutePath());QSaveFile file(preferences_);
    const auto bytes=QJsonDocument(QJsonObject{{"version",1},{"favorites",QJsonArray::fromStringList(favorites.values())},{"hidden",QJsonArray::fromStringList(hidden.values())},{"appFolders",QJsonArray::fromVariantList(appFolders_)},
        {"appSort",appSort_},{"appOrder",QJsonArray::fromStringList(appOrder_)}}).toJson();
    if(bytes.size()>1024*1024||!file.open(QIODevice::WriteOnly)||file.write(bytes)!=bytes.size()||!file.commit()){status_="Could not save application preferences. Your previous settings are unchanged.";return false;}
    favorites_=favorites;hiddenIds_=hidden;status_.clear();return true;
}
void AppsController::menuAction(int index) {
    if(menuId_.isEmpty())return;
    if(!windowChoiceMenu_.isEmpty()) {
        const auto wid=windowChoiceMenu_.value(index).toMap()["id"].toString();
        windowChoiceMenu_.clear();menuId_.clear();
        if(!wid.isEmpty())windowAction("choose-window",wid);
        emit changed();return;
    }
    if(menuId_.startsWith("folder:")) {
        const auto id=menuId_;
        menuId_.clear();
        if(index==0 && railFocused_)openQuickFolder(id);
        else if(index==0) enterFolder(id=="folder:back" ? QString() : id);
        else emit changed();
        return;
    }
    if(menuId_.startsWith("window:")) {
        if(index==0)emit commandRequested({{"command","close"},{"id",menuId_}});
        menuId_.clear();emit changed();return;
    }
    if(menuId_.startsWith("game:")){menuId_.clear();emit changed();return;}
    const auto previous=railFocused_?selected():QString{};
    auto favorites=favorites_,hidden=hiddenIds_;
    if(index==0){
        if(!favorites.remove(menuId_)) {
            if(visibleFavoriteCount()>=favoriteCapacity_) {status_="Favorites are full. Remove a favorite first.";emit changed();return;}
            favorites.insert(menuId_);
        }persist(favorites,hidden);
    }
    else if(index==1){if(!hidden.remove(menuId_))hidden.insert(menuId_);persist(favorites,hidden);}
    else if(index==2){showHidden();return;}
    else if (menu().value(index).toMap()["action"]=="home-pin") {
        const auto app=menuTarget();
        if(app.isEmpty() || !toggleHomeShortcut || !toggleHomeShortcut(app))status_=tr("Could not update Home.");
        else status_.clear();
    }
    else if (menu().value(index).toMap()["action"]=="move") {
        const auto target=menu().value(index).toMap()["target"].toString();
        const auto source=menuId_;
        menuId_.clear();
        moveShortcut(source,target);
        return;
    }
    else if (menu().value(index).toMap()["action"]=="group") {
        groupSource_=menuId_; menuId_.clear(); activeFolder_.clear(); desktopScope_.clear(); search_.clear();
        normalize({},groupSource_); emit changed(); return;
    } else if (menu().value(index).toMap()["action"]=="ungroup") {
        auto next=appFolders_;
        for (int i=0;i<next.size();++i) {
            auto row=next[i].toMap();
            if (row["id"]!=activeFolder_) continue;
            auto members=row["members"].toStringList(); members.removeAll(menuId_);
            if (members.isEmpty()) next.removeAt(i);
            else {row["members"]=members;next[i]=row;}
            menuId_.clear(); saveFolders(next); return;
        }
    }
    else if (menu().value(index).toMap()["action"] == "new-window")
        emit commandRequested({{"command","new-window"},{"id",menuId_}});
    else if (menu().value(index).toMap()["action"] == "close")
        emit commandRequested({{"command","close"},{"id",menuId_}});
    menuId_.clear();normalize(previous);emit changed();
}
void AppsController::showHidden(){activeFolder_.clear();search_.clear();groupSource_.clear();scopeFocus_=-1;desktopScope_.clear();hidden_=!hidden_;focus_=0;railFocused_=false;menuId_.clear();emit changed();}
void AppsController::leave(bool preserveLocation){groupSource_.clear();search_.clear();pendingFirst_.clear();pendingSecond_.clear();quickFolder_.clear();windowChoiceMenu_.clear();menuId_.clear();scopeFocus_=-1;if(!preserveLocation){desktopScope_.clear();activeFolder_.clear();hidden_=false;railFocused_=false;}normalize();emit changed();}
void AppsController::showControls(){if(!current_.isEmpty()){status_.clear();emit commandRequested({{"command","controls"}});}}
void AppsController::control(int index) {
    if(current_.isEmpty()||index<0||index>2)return;
    controls_=false;status_.clear();
    emit commandRequested({{"command",index==1?"minimize":index==2?"close":"resume"},{"id",current_}});emit changed();
}
void AppsController::dispatch(Action action,bool quick) {
    if(quick && menuId_.isEmpty()) {
        // An empty/changed quick tray must never activate an invisible Apps-grid item.
        if(rail().isEmpty())return;
        railFocused_=true;
        if(action==Action::Confirm){open(railFocus_,true);return;}
        if(action==Action::LocalAction){options(railFocus_,true);return;}
        if(action==Action::Left || action==Action::Right) {
            railFocus_+=action==Action::Right?1:-1;normalize();emit changed();
        }
        return;
    }
    if(!quick && desktopNavigation_ && menuId_.isEmpty() && !railFocused_) {
        if (action==Action::Back && !groupSource_.isEmpty()) {groupSource_.clear();emit changed();return;}
        if (action==Action::Back && !search_.isEmpty()) {applySearch({});return;}
        if(scopeFocus_>=0) {
            if(action==Action::Up)scopeFocus_=std::max(0,scopeFocus_-1);
            else if(action==Action::Down)scopeFocus_=std::min(5+int(categories().size()),scopeFocus_+1);
            else if(action==Action::Confirm){
                if(scopeFocus_==4)editSearch();
                else if(scopeFocus_==5)cycleSort();
                else if(scopeFocus_>5)setDesktopScope(categories().value(scopeFocus_-6).toMap()["id"].toString());
                else if(scopeFocus_==3){if(!hidden_)showHidden();}
                else {
                    const auto choice=scopeFocus_;
                    if(hidden_)showHidden();
                    setDesktopScope(choice==1?"running":choice==2?"pinned":QString());
                }
                scopeFocus_=-1;
            }
            else if(action==Action::Right || action==Action::Back)scopeFocus_=-1;
            if (scopeFocus_==5 && (desktopScope_=="running" || desktopScope_=="pinned"))
                scopeFocus_=action==Action::Up || categories().isEmpty() ? 4 : 6;
            emit changed();return;
        }
        if(action==Action::Left && focus_%std::max(1,gridColumns_)==0){
            scopeFocus_=hidden_?3:desktopScope_=="pinned"?2:desktopScope_=="running"?1:0;
            if (desktopScope_.startsWith("category:")) {
                const auto sections=categories();
                for(int i=0;i<sections.size();++i)if(sections[i].toMap()["id"]==desktopScope_)scopeFocus_=6+i;
            }
            emit changed();return;
        }
    }
    if(!menuId_.isEmpty()) {
        if(action==Action::Back)menuId_.clear();
        else if(action==Action::Up)menuFocus_=std::max(0,menuFocus_-1);
        else if(action==Action::Down)menuFocus_=std::min(int(menu().size())-1,menuFocus_+1);
        else if(action==Action::Confirm){menuAction(menuFocus_);return;}
    } else if(action==Action::Back) {if(hidden_)showHidden();else if(!desktopScope_.isEmpty())setDesktopScope({});else if(!activeFolder_.isEmpty())enterFolder({});else emit homeRequested();}
    else if(action==Action::Secondary){showHidden();return;}
    else if(action==Action::ToggleContinue){railFocused_=!railFocused_&&!rail().isEmpty();}
    else if(action==Action::LocalAction){options(railFocused_?railFocus_:focus_,railFocused_);return;}
    else if(action==Action::Confirm){open(railFocused_?railFocus_:focus_,railFocused_);return;}
    else {
        const int delta=action==Action::Left?-1:action==Action::Right?1:action==Action::Up?(railFocused_?-1:-gridColumns_):action==Action::Down?(railFocused_?1:gridColumns_):0;
        (railFocused_?railFocus_:focus_)+=delta;normalize();
    }emit changed();
}
}
