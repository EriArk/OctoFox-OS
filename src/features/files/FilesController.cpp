#include "FilesController.h"
#include <QUrl>
#include <QDir>
#include <QFileInfo>
#include <QLocale>
#include <QSaveFile>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonArray>
#include <QStorageInfo>
#include <QStandardPaths>
#include <QCryptographicHash>
#include <algorithm>
namespace trainer {
namespace {
QVariantMap item(QString id,QString label,QString icon={}) {return {{"id",id},{"label",label},{"icon",icon}};}
QString normalize(QString value){
    if(value.startsWith('/'))return QUrl::fromLocalFile(QDir::cleanPath(value)).toString();
    QUrl url(value);if(url.scheme().isEmpty())url=QUrl::fromLocalFile(QDir::cleanPath(value));url.setPassword({});url.setFragment({});return url.adjusted(QUrl::NormalizePathSegments|QUrl::StripTrailingSlash).toString();}
QString child(QString parent,QString name){QUrl url(parent);auto path=url.path();if(!path.endsWith('/'))path+='/';url.setPath(path+name);return url.toString();}
}
FilesController::FilesController(QObject* parent):QObject(parent) {
    for(int side=0;side<2;++side) {
        connect(&listing(side),&FilesService::listed,this,[this,side](QString url,QVariantList entries,QString error){
            auto& p=panes_[side];
            if(url!=p.url_)return;
            p.busy_=false;
            p.entries_=std::move(entries);
            if(!error.isEmpty())p.error_=error;
            rebuild(p);
        });
    }
    connect(&service_,&FilesService::changed,this,[this]{
        bool refresh=false;for(const auto& value:service_.tasks()) {const auto task=value.toMap();const auto id=task["id"].toString();
            if(task["terminal"].toBool() && dialog_.value("task")==id)dialog_.clear();
            if(task["terminal"].toBool()&&!finished_.contains(id)){finished_.insert(id);refresh=true;if(task["state"]=="error")pane().error_=task["subtitle"].toString();}
            if(!task["question"].toString().isEmpty()&&dialog_.isEmpty()) {
                dialog_={{"title","File already exists"},{"text",task["question"]},{"task",id},{"actions",QVariantList{item("skip","Skip"),item("keep","Keep both"),item("replace","Replace"),item("cancel","Cancel operation")}}};dialogIndex_=0;
            }
        }
        if(refresh)for(int i=0;i<=(dual_?1:0);++i)this->refresh(i);
        Q_EMIT changed();
    });
}
void FilesController::configure(const QString& directory,const QString& owner){
    if(owner_==owner)return;
    persist();
    owner_=owner;
    preferences_.clear();
    clipboard_.clear();
    cut_=false;
    finished_.clear();
    dialog_.clear();
    pendingSources_.clear();
    textAction_.clear();
    service_.reset();
    if(!directory.isEmpty()&&!owner.isEmpty())
        preferences_=QDir(directory).filePath("files-"+QString::fromLatin1(QCryptographicHash::hash(owner.toUtf8(),QCryptographicHash::Sha256).toHex())+".json");
    restore();
}
void FilesController::restore(){
    for(int i=0;i<2;++i){listing(i).cancelListing();panes_[i]=Pane{};}
    active_=0;
    area_="files";
    controls_=true;
    menuOpen_=false;
    menuUrl_.clear();
    QFile file(preferences_);
    QJsonObject state;
    if(!preferences_.isEmpty() && file.open(QIODevice::ReadOnly))state=QJsonDocument::fromJson(file.readAll()).object();
    const auto desktop=state["desktop"].toObject();
    dual_=desktopPlaces_ && desktop["dual"].toBool();
    sidebar_=std::clamp(desktop["sidebar"].toInt(192),136,360);
    ratio_=std::clamp(desktop["ratio"].toDouble(.5),.2,.8);
    bookmarks_=desktop["bookmarks"].toVariant().toStringList();
    system_=false;
    for(int i=0;i<2;++i){
        auto& p=panes_[i];
        const auto data=desktopPlaces_?desktop[i?"right":"left"].toObject():state;
        p.url_=data["url"].toString();
        p.grid_=data["grid"].toBool(i==0);
        p.hidden_=data["hidden"].toBool();
        p.sort_=data["sort"].toString("name");
        p.descending_=data["descending"].toBool();
    }
    if(entered_)enter();
    publishRows();Q_EMIT changed();
}
void FilesController::persist(){
    if(preferences_.isEmpty()||pane().url_.isEmpty())return;
    QFile old(preferences_);
    QJsonObject state;
    if(old.open(QIODevice::ReadOnly)){state=QJsonDocument::fromJson(old.readAll()).object();old.close();}
    state["version"]=1;
    if(desktopPlaces_){
        QJsonObject desktop{{"dual",dual_},{"sidebar",sidebar_},{"ratio",ratio_},{"bookmarks",QJsonArray::fromStringList(bookmarks_)}};
        for(int i=0;i<2;++i){
            const auto& p=panes_[i];
            desktop[i?"right":"left"]=QJsonObject{{"url",p.url_},{"grid",p.grid_},{"hidden",p.hidden_},{"sort",p.sort_},{"descending",p.descending_}};
        }
        state["desktop"]=desktop;
    }else{
        state["url"]=pane().url_;state["grid"]=pane().grid_;state["hidden"]=pane().hidden_;
    }
    QSaveFile file(preferences_);
    if(file.open(QIODevice::WriteOnly)){file.write(QJsonDocument(state).toJson());file.commit();}
}
void FilesController::refreshPlaces() {
    const auto previous=places_.value(placeIndex_).toMap().value("url");
    places_=service_.places();
    if(desktopPlaces_) {
        QVariantList favorites,drives,system;
        for(auto value:places_) {
            auto row=value.toMap();
            const auto path=QUrl(row["url"].toString()).toLocalFile();
            const auto icon=row["icon"].toString();
            const bool mount=icon.startsWith("drive-") || icon=="network-server";
            const bool internal=icon=="drive-harddisk" && !path.startsWith("/run/media/") && !path.startsWith("/media/") && !path.startsWith("/mnt/");
            if(internal && (!system_ || (path!="/" && path!="/home")))continue;
            row["section"]=internal?"System":mount?"Drives":"Places";
            (internal?system:mount?drives:favorites).append(row);
        }
        for(auto type:{QStandardPaths::MusicLocation,QStandardPaths::MoviesLocation}){
            QDir dir(QStandardPaths::writableLocation(type));
            if(dir.exists())favorites<<QVariantMap{{"name",dir.dirName()},{"section","Places"},{"icon","folder"},{"url",QUrl::fromLocalFile(dir.absolutePath()).toString()}};
        }
        for(const auto& url:bookmarks_)
            favorites<<QVariantMap{{"name",QUrl(url).fileName()},{"url",url},{"icon","folder"},{"section","Bookmarks"}};
        places_=favorites+drives+system;
    }
    placeIndex_=0;
    for(int i=0;i<places_.size();++i)if(places_[i].toMap()["url"]==previous)placeIndex_=i;
}
void FilesController::setDesktopPlaces(bool value) {
    if(desktopPlaces_==value)return;
    persist();
    desktopPlaces_=value;
    restore();
}
void FilesController::activatePane(int side){
    if(!dual_ || side<0 || side>1 || side==active_ || modal() || menuOpen_)return;
    active_=side;
    menuUrl_.clear();
    area_="files";
    Q_EMIT rowsChanged();Q_EMIT changed();
}
void FilesController::setLayout(int sidebar,double ratio){
    if(!desktopPlaces_)return;
    sidebar_=std::clamp(sidebar,136,360);
    ratio_=std::clamp(ratio,.2,.8);
    persist();Q_EMIT changed();
}
void FilesController::setSearch(const QString& query){
    if(modal() || pane().query_==query)return;
    pane().query_=query;
    rebuild();
}
void FilesController::sortBy(const QString& column){
    if(!QStringList{"name","size","type","mtime"}.contains(column))return;
    auto& p=pane();
    p.descending_=p.sort_==column && !p.descending_;
    p.sort_=column;
    persist();rebuild();
}
void FilesController::pick(int index,bool toggle,bool range){
    auto& p=pane();
    if(modal() || index<0 || index>=p.rows_.size())return;
    if(!toggle)p.selected_.clear();
    if(range){
        if(p.anchor_<0)p.anchor_=p.index_;
        for(int i=std::min(index,p.anchor_);i<=std::max(index,p.anchor_);++i)
            p.selected_.insert(p.rows_[i].toMap()["url"].toString());
    }else{
        p.anchor_=index;
        const auto url=p.rows_[index].toMap()["url"].toString();
        if(!p.selected_.remove(url))p.selected_.insert(url);
    }
    p.index_=index;area_="files";
    publishRows();Q_EMIT changed();
}
void FilesController::itemCommand(const QString& action){
    if(modal()||menuOpen_)return;
    menuUrl_=pane().rows_.value(pane().index_).toMap()["url"].toString();
    if(!menuUrl_.isEmpty())command(action);
}
void FilesController::transfer(bool move,int source,int side,int folder){
    if(!desktopPlaces_ || modal() || side<0 || side>int(dual_) || panes_[side].busy_)return;
    QString target=panes_[side].url_;
    if(folder>=0){
        const auto row=panes_[side].rows_.value(folder).toMap();
        if(!row["directory"].toBool())return;
        target=row["url"].toString();
    }
    const auto url=pane().rows_.value(source).toMap()["url"].toString();
    if(url.isEmpty())return;
    operation(move?"move":"copy",pane().selected_.contains(url)?selectedUrls():QStringList{url},target);
}
void FilesController::toggleSelection(int index) {
    if(index<0 || index>=pane().rows_.size() || modal())return;
    const auto url=pane().rows_.at(index).toMap().value("url").toString();
    if(!pane().selected_.remove(url))pane().selected_.insert(url);
    select(index);publishRows();Q_EMIT changed();
}
void FilesController::copyInto(int source,int directory) {
    if(modal() || source<0 || source>=pane().rows_.size() || directory<0 || directory>=pane().rows_.size())return;
    const auto target=pane().rows_.at(directory).toMap();
    if(!target.value("directory").toBool())return;
    const auto destination=target.value("url").toString();
    const auto dragged=pane().rows_.at(source).toMap().value("url").toString();
    const auto sources=pane().selected_.contains(dragged)?selectedUrls():QStringList{dragged};
    for(const auto& url:sources)if(url==destination || QUrl(url).isParentOf(QUrl(destination)))return;
    operation("copy",sources,destination);
}
void FilesController::refresh(int side){
    auto& p=panes_[side];
    if(p.url_.isEmpty())return;
    if(p.history_.isEmpty()){p.history_<<p.url_;p.historyIndex_=0;}
    p.busy_=true;
    listing(side).list(p.url_);
}
void FilesController::enter(){
    entered_=true;
    refreshPlaces();
    for(int i=0;i<=int(dual_);++i){
        if(panes_[i].url_.isEmpty())panes_[i].url_=QUrl::fromLocalFile(QDir::homePath()).toString();
        refresh(i);
    }
    Q_EMIT changed();
}
void FilesController::leave(){entered_=false;menuOpen_=false;Q_EMIT changed();}
void FilesController::load(const QString& url){
    auto& p=pane();
    menuUrl_.clear();
    p.url_=url;p.error_.clear();p.query_.clear();p.selected_.clear();p.index_=0;p.anchor_=-1;
    p.entries_.clear();p.rows_.clear();area_="files";menuOpen_=false;
    refresh(active_);persist();publishRows();Q_EMIT changed();
}
void FilesController::navigate(QString value){
    if(modal())return;
    if(desktopPlaces_ && !value.startsWith('/') && QUrl(value).scheme().isEmpty()){
        if(value=="~" || value.startsWith("~/"))value=QDir::homePath()+value.mid(1);
        else if(QUrl(pane().url_).isLocalFile())value=QDir(QUrl(pane().url_).toLocalFile()).absoluteFilePath(value);
    }
    const auto url=normalize(value);const QUrl parsed(url);if(!QStringList{"file","trash","smb","sftp","ftp","dav","davs","network"}.contains(parsed.scheme())){pane().error_="This location is not supported";Q_EMIT changed();return;}
    if(url!=pane().url_){pane().history_=pane().history_.mid(0,pane().historyIndex_+1);pane().history_<<url;pane().historyIndex_=pane().history_.size()-1;}load(url);
}
void FilesController::rebuild(Pane& p){
    const auto chosen=p.rows_.value(p.index_).toMap()["url"].toString();
    p.rows_.clear();
    QSet<QString> visible;
    for(const auto& value:p.entries_){
        const auto row=value.toMap();
        if(!p.hidden_ && row["hidden"].toBool())continue;
        if(!p.query_.isEmpty() && !row["name"].toString().contains(p.query_,Qt::CaseInsensitive))continue;
        p.rows_<<row;
        visible.insert(row["url"].toString());
    }
    p.selected_.intersect(visible);
    if(p.sort_!="name" || p.descending_){
        std::stable_sort(p.rows_.begin(),p.rows_.end(),[&](const QVariant& l,const QVariant& r){
            const auto a=l.toMap(),b=r.toMap();
            if(a["directory"]!=b["directory"])return a["directory"].toBool();
            const auto x=a[p.sort_],y=b[p.sort_];
            if(p.sort_=="size" || p.sort_=="mtime")
                return p.descending_?x.toLongLong()>y.toLongLong():x.toLongLong()<y.toLongLong();
            const int cmp=QString::localeAwareCompare(x.toString(),y.toString());
            return p.descending_?cmp>0:cmp<0;
        });
    }
    p.index_=std::clamp(p.index_,0,std::max(0,int(p.rows_.size())-1));
    for(int i=0;i<p.rows_.size();++i)if(p.rows_[i].toMap()["url"]==chosen)p.index_=i;
    p.anchor_=-1;
    publishRows();Q_EMIT changed();
}
QVariantList FilesController::rows() const{return pane().rows_;}
void FilesController::publishRows(){
    for(auto& p:panes_)for(int i=0;i<p.rows_.size();++i){
        auto row=p.rows_.at(i).toMap();const bool selected=p.selected_.contains(row["url"].toString());
        if(row["selected"].toBool()!=selected){row["selected"]=selected;p.rows_[i]=row;}
    }
    Q_EMIT rowsChanged();
}
static QVariantList crumbs(const QString& location,bool desktop){
    QVariantList result;QUrl url(location);auto parts=url.path().split('/',Qt::SkipEmptyParts);
    QUrl base=url;base.setPath("/");
    result<<QVariantMap{{"label",url.isLocalFile()?"Storage":url.scheme()=="trash"?"Trash":url.host().isEmpty()?url.scheme():url.host()},{"url",base.toString()}};
    QString path;
    for(const auto& part:parts){
        path+="/"+part;base.setPath(path);
        if(desktop && url.isLocalFile() && path==QDir::homePath()){
            result.resize(1);result<<QVariantMap{{"label","Home"},{"url",base.toString()}};
        }else result<<QVariantMap{{"label",part},{"url",base.toString()}};
    }
    return result;
}
QVariantList FilesController::breadcrumbs() const {return crumbs(pane().url_,desktopPlaces_);}
QVariantMap FilesController::paneView(int side) const{
    const auto& p=panes_[side];
    const QUrl url(p.url_);
    return {{"url",p.url_},{"path",url.isLocalFile()?url.toLocalFile():p.url_},{"busy",p.busy_},{"error",p.error_},
            {"query",p.query_},{"grid",p.grid_},{"index",p.index_},{"selected",p.selected_.size()},{"count",p.rows_.size()},
            {"sort",p.sort_},{"descending",p.descending_},{"crumbs",crumbs(p.url_,desktopPlaces_)},
            {"back",p.historyIndex_>0},{"forward",p.historyIndex_+1<p.history_.size()},
            {"bookmarked",bookmarks_.contains(p.url_)},{"bookmarkable",!url.fileName().isEmpty() && url.toLocalFile()!=QDir::homePath()}};
}
QVariantMap FilesController::view() const{
    auto v=paneView(active_);
    if(menuOpen_)v.insert("menuUrl",menuUrl_);
    v.insert(QVariantMap{{"controls",controls_},{"area",area_},{"placeIndex",placeIndex_},{"controlIndex",controlIndex_},
            {"menuIndex",menuIndex_},{"dialogIndex",dialogIndex_},{"menuOpen",menuOpen_},{"active",active_},
            {"dual",dual_},{"system",system_},{"sidebar",sidebar_},{"ratio",ratio_},{"paste",!clipboard_.isEmpty()}});
    return v;
}
QVariantList FilesController::controls() const{return {item("back","Back","arrow-left"),item("forward","Forward","arrow-right"),item("up","Up","arrow-up"),item("search",pane().query_.isEmpty()?"Search":"Clear search","magnifying-glass"),item("view",pane().grid_?"List":"Grid",pane().grid_?"list":"squares-four"),item("new","New folder","folder-plus"),item("paste","Paste","clipboard"),item("more","More","dots-three")};}
QVariantList FilesController::menu() const {
    if(!menuOpen_)return {};
    QVariantList result;
    if(menuUrl_==":sort")return {item("sort-name","Name"),item("sort-type","Type"),item("sort-size","Size"),item("sort-mtime","Modified")};
    if(!menuUrl_.isEmpty()){
        if(!pointerGroup_)result<<item("open","Open")<<item("select",pane().selected_.contains(menuUrl_)?"Deselect":"Select");
        result<<item("copy","Copy")<<item("cut","Cut");
        if(pane().selected_.size()<2)result<<item("rename","Rename");
        if(!pane().url_.startsWith("trash:"))result<<item("trash","Move to Trash");
        result<<item("delete","Delete permanently");
        if(!pointerGroup_)result<<item("properties","Properties");
    }
    else {result<<item("location","Open location")<<item("select-all","Select all")<<item("clear-selection","Clear selection")<<item("hidden",pane().hidden_?"Hide hidden files":"Show hidden files")<<item("refresh","Refresh");}
    if(desktopPlaces_ && menuUrl_.isEmpty()){
        result<<item("dual",dual_?"Single pane":"Dual pane")<<item("sort","Sort by…")<<item("system",system_?"Hide system":"Show system");
        if(paneView(active_)["bookmarkable"].toBool())result<<item("bookmark",bookmarks_.contains(pane().url_)?"Remove bookmark":"Add bookmark");
    }
    if(dual_){
        if(!pointerGroup_ || menuUrl_.isEmpty())result<<item("other","Switch pane");
        if(!menuUrl_.isEmpty())result<<item("copy-other","Copy to other pane")<<item("move-other","Move to other pane");
    }
    return result;
}
void FilesController::select(int index){if(index<0||index>=pane().rows_.size())return;if(pane().index_==index && area_=="files")return;pane().index_=index;area_="files";Q_EMIT changed();}
void FilesController::activate(int index){if(modal()||pane().busy_||index<0||index>=pane().rows_.size())return;select(index);const auto row=pane().rows_[index].toMap();if(!desktopPlaces_ && !pane().selected_.isEmpty()){const auto url=row["url"].toString();if(!pane().selected_.remove(url))pane().selected_.insert(url);publishRows();Q_EMIT changed();return;}
    if(row["directory"].toBool())navigate(row["url"].toString());else Q_EMIT openRequested(row["url"].toString());
}
void FilesController::context(int index,bool pointer){if(modal())return;if(index>=pane().rows_.size())index=-1;if(index>=0)select(index);menuUrl_=index>=0?pane().rows_.value(index).toMap()["url"].toString():QString();
    pointerGroup_=pointer && index>=0 && pane().selected_.contains(menuUrl_) && pane().selected_.size()>1;
    menuOpen_=true;menuIndex_=0;Q_EMIT changed();}
QStringList FilesController::selectedUrls() const {return pane().selected_.isEmpty()?QStringList{menuUrl_}:pane().selected_.values();}
static QString transferError(const QStringList& sources,const QString& destination,bool move){
    const QUrl target(destination);
    if(!target.isValid() || target.scheme()=="trash" || target.scheme()=="network")
        return "Choose a writable destination folder";
    QString path;
    if(target.isLocalFile()){
        const QFileInfo dir(target.toLocalFile());
        path=dir.canonicalFilePath();
        if(path.isEmpty() || !dir.isDir())return "Destination is no longer available";
        const QStorageInfo volume(path);
        if(!volume.isReady() || volume.isReadOnly() || !dir.isWritable())return "Destination is not writable";
    }
    for(const auto& src:sources){
        const auto url=QUrl(src).adjusted(QUrl::StripTrailingSlash);
        if(!url.isValid() || url.path()=="/")return "Invalid source";
        if(url.adjusted(QUrl::RemoveFilename|QUrl::StripTrailingSlash)==target.adjusted(QUrl::StripTrailingSlash))
            return "Choose a different folder";
        if(url==target || url.isParentOf(target))return "Cannot transfer a folder into itself";
        if(!url.isLocalFile())continue;
        const QFileInfo file(url.toLocalFile());
        const auto canonical=file.canonicalFilePath();
        if(canonical.isEmpty() || !file.isReadable())return "Source is no longer available";
        const auto parent=file.dir().canonicalPath();
        if(move && (!QFileInfo(parent).isWritable() || QStorageInfo(parent).isReadOnly()))return "Source folder is read-only";
        if(path.isEmpty())continue;
        if(parent==path)return "Choose a different folder";
        if(path==canonical || path.startsWith(canonical+"/") || canonical=="/")
            return "Cannot transfer a folder into itself";
        if(QFileInfo(QDir(path).filePath(file.fileName())).isSymLink())
            return "Destination name is a symbolic link";
    }
    return {};
}
bool FilesController::operation(QString op,QStringList sources,QString destination){
    sources.removeAll({});
    auto& p=pane();
    p.error_.clear();
    if((sources.isEmpty()&&op!="mkdir")||!service_.available())
        p.error_="File operations are unavailable in this development build";
    else if(op=="copy" || op=="move")p.error_=transferError(sources,destination,op=="move");
    if(!p.error_.isEmpty()){Q_EMIT changed();return false;}
    service_.start(op,sources,destination);
    p.selected_.clear();publishRows();Q_EMIT changed();
    return true;
}
void FilesController::command(const QString& action){if(modal())return;menuOpen_=false;
    if(action=="dismiss"){menuUrl_.clear();Q_EMIT changed();return;}
    if(action=="rename" && desktopPlaces_ && pane().selected_.size()>1){Q_EMIT changed();return;}
    if(desktopPlaces_ && action=="dual"){
        if(dual_)activatePane(0);
        dual_=!dual_;
        if(dual_){
            if(panes_[1].url_.isEmpty())panes_[1].url_=pane().url_;
            refresh(1);
        }
        area_="files";persist();Q_EMIT changed();return;
    }
    if(desktopPlaces_ && action=="other"){activatePane(1-active_);return;}
    if(dual_ && (action=="copy-other" || action=="move-other")){
        if(panes_[1-active_].busy_ || pane().busy_){Q_EMIT changed();return;}
        operation(action=="copy-other"?"copy":"move",selectedUrls(),panes_[1-active_].url_);return;
    }
    if(desktopPlaces_ && action=="system"){system_=!system_;refreshPlaces();}
    if(desktopPlaces_ && action=="bookmark" && paneView(active_)["bookmarkable"].toBool()){
        if(!bookmarks_.removeAll(pane().url_))bookmarks_.append(pane().url_);
        refreshPlaces();persist();
    }
    if(action.startsWith("sort-")){sortBy(action.mid(5));Q_EMIT changed();return;}
    if(action=="sort"){
        menuUrl_=":sort";menuIndex_=0;menuOpen_=true;Q_EMIT changed();return;
    }
    if(action=="back"){if(pane().historyIndex_>0)load(pane().history_[--pane().historyIndex_]);else if(!desktopPlaces_)command("up");}
    else if(action=="forward"){if(pane().historyIndex_+1<pane().history_.size())load(pane().history_[++pane().historyIndex_]);}
    else if(action=="up"){QUrl url(pane().url_);auto path=url.path();if(path.endsWith('/')&&path.size()>1)path.chop(1);path=path.left(path.lastIndexOf('/')+1);if(path.isEmpty())path="/";url.setPath(path);if(url.toString()!=pane().url_)navigate(url.toString());}
    else if(action=="refresh") {refreshPlaces();pane().error_.clear();refresh(active_);}
    else if(action=="view"){pane().grid_=!pane().grid_;area_="files";persist();}
    else if(action=="more")context();
    else if(action=="hidden"){pane().hidden_=!pane().hidden_;persist();rebuild();}
    else if(action=="search"&&!pane().query_.isEmpty()){pane().query_.clear();rebuild();}
    else if(action=="search"||action=="location"||action=="new"||action=="rename"){
        textAction_=action;textBase_=action=="rename"?menuUrl_:pane().url_;
        Q_EMIT textRequested(action=="new"?"New folder":action=="rename"?"Rename":action=="location"?"Open location":"Search this folder",action=="rename"?QUrl(menuUrl_).fileName():action=="location"?pane().url_:QString(),action=="location"?2048:255);
    } else if(action=="open"){const auto url=menuUrl_;pane().selected_.clear();for(int i=0;i<pane().rows_.size();++i)if(pane().rows_[i].toMap()["url"]==url){activate(i);break;}}
    else if(action=="select"){if(!pane().selected_.remove(menuUrl_))pane().selected_.insert(menuUrl_);}
    else if(action=="select-all"){for(const auto& value:pane().rows_)pane().selected_.insert(value.toMap()["url"].toString());}
    else if(action=="clear-selection")pane().selected_.clear();
    else if(action=="copy"||action=="cut"){clipboard_=selectedUrls();cut_=action=="cut";}
    else if(action=="paste"&&!clipboard_.isEmpty()){if(operation(cut_?"move":"copy",clipboard_,pane().url_) && cut_)clipboard_.clear();}
    else if(action=="trash"||action=="delete"){
        pendingSources_=selectedUrls();pendingOperation_=action;dialogIndex_=0;
        dialog_={{"title",action=="trash"?"Move to Trash?":"Delete permanently?"},{"text",QString("%1 item(s)\n%2").arg(pendingSources_.size()).arg(pendingSources_.size()==1?QUrl(pendingSources_.first()).fileName():"Selected files and folders")},{"actions",QVariantList{item("cancel","Cancel"),item("confirm",action=="trash"?"Move to Trash":"Delete")}}};
    } else if(action=="properties"){
        QVariantMap row;for(const auto& value:pane().rows_)if(value.toMap()["url"]==menuUrl_)row=value.toMap();dialogIndex_=0;
        dialog_={{"title",row["name"]},{"text",QUrl(menuUrl_).toDisplayString(QUrl::RemoveUserInfo)+"\n"+QLocale().formattedDataSize(row["size"].toLongLong())+" · "+row["modified"].toString()},{"actions",QVariantList{item("cancel","Close")}}};
    }
    publishRows();Q_EMIT changed();
}
void FilesController::applyText(const QString& text){const auto action=textAction_;textAction_.clear();if(action=="search"){pane().query_=text;rebuild();return;}if(action=="location"){navigate(text);return;}
    if(text.isEmpty()||text=="."||text==".."||text.contains('/')||text.contains('\\')||text.contains(QChar(0))){pane().error_="Enter a single file or folder name";Q_EMIT changed();return;}
    if(action=="new")operation("mkdir",{},child(textBase_,text));
    if(action=="rename"){QUrl parent(textBase_);auto path=parent.path();parent.setPath(path.left(path.lastIndexOf('/')+1));operation("rename",{textBase_},child(parent.toString(),text));}
}
void FilesController::answer(int index){const auto actions=dialog_["actions"].toList();if(index<0||index>=actions.size())return;const auto id=actions[index].toMap()["id"].toString(),task=dialog_["task"].toString();dialog_.clear();
    if(!task.isEmpty())service_.answer(task,id);else if(id=="confirm")operation(pendingOperation_,pendingSources_,pendingDestination_);pendingSources_.clear();Q_EMIT changed();
}
void FilesController::hideControls(bool hide){if((area_=="controls"&&hide)||controls_==!hide)return;controls_=!hide;Q_EMIT changed();}
void FilesController::setColumns(int columns){columns_=std::max(1,columns);}
void FilesController::focus(const QString& area,int index){if(area=="places"){area_=area;placeIndex_=std::clamp(index,0,std::max(0,int(places_.size())-1));}else if(area=="crumbs"){area_=area;controlIndex_=std::clamp(index,0,std::max(0,int(breadcrumbs().size())-1));}else if(area=="controls"){area_=area;controlIndex_=std::clamp(index,0,7);controls_=true;}else select(index);Q_EMIT changed();}
void FilesController::dispatch(Action action){
    if(modal()){const auto count=dialog_["actions"].toList().size();if(action==Action::Up||action==Action::Left)dialogIndex_=std::max(0,dialogIndex_-1);if(action==Action::Down||action==Action::Right)dialogIndex_=std::min(int(count)-1,dialogIndex_+1);if(action==Action::Confirm)answer(dialogIndex_);if(action==Action::Back){if(dialog_["task"].toString().isEmpty())answer(0);else answer(count-1);}Q_EMIT changed();return;}
    if(menuOpen_){const auto list=menu();if(action==Action::Up)menuIndex_=std::max(0,menuIndex_-1);if(action==Action::Down)menuIndex_=std::min(int(list.size())-1,menuIndex_+1);if(action==Action::Confirm)command(list.value(menuIndex_).toMap()["id"].toString());if(action==Action::Back){menuOpen_=false;menuUrl_.clear();}Q_EMIT changed();return;}
    if(desktopPlaces_ && action==Action::LocalAction){area_=area_=="controls"?"files":"controls";controlIndex_=0;}
    else if(action==Action::LocalAction){controls_=!controls_;if(controls_)area_="controls";else area_="files";}
    else if(action==Action::ContextMenu)context(desktopPlaces_ && area_!="files"?-1:pane().index_);
    else if(action==Action::Back){if(!pane().selected_.isEmpty()){pane().selected_.clear();publishRows();}else if(desktopPlaces_ && pane().historyIndex_<=0)command("up");else command("back");}
    else if(action==Action::ScrollUp||action==Action::ScrollDown){hideControls(action==Action::ScrollDown);Q_EMIT scrollRequested(action==Action::ScrollDown?1:-1);}
    else if(action==Action::Confirm){if(area_=="crumbs")navigate(breadcrumbs().value(controlIndex_).toMap()["url"].toString());else if(area_=="places")navigate(places_.value(placeIndex_).toMap()["url"].toString());else if(area_=="controls")command(controls().value(controlIndex_).toMap()["id"].toString());else activate(pane().index_);}
    else if(action==Action::ChangeView)command("view");
    else if(area_=="crumbs"){if(action==Action::Left)controlIndex_=std::max(0,controlIndex_-1);if(action==Action::Right)controlIndex_=std::min(int(breadcrumbs().size())-1,controlIndex_+1);if(action==Action::Down)area_="files";}
    else if(area_=="places"){if(action==Action::Up)placeIndex_=std::max(0,placeIndex_-1);if(action==Action::Down)placeIndex_=std::min(int(places_.size())-1,placeIndex_+1);if(action==Action::Right)area_="files";}
    else if(area_=="controls"){if(desktopPlaces_ && (action==Action::Left || action==Action::Right)){
            static const QList<int> order{0,1,2,5,6,3,4,7};
            const int step=action==Action::Left?-1:1;
            controlIndex_=order[std::clamp(int(order.indexOf(controlIndex_))+step,0,7)];
        }else{
            if(action==Action::Left)controlIndex_=std::max(0,controlIndex_-1);
            if(action==Action::Right)controlIndex_=std::min(7,controlIndex_+1);
        }if(action==Action::Up || (desktopPlaces_ && action==Action::Down))area_="files";}
    else {const int stride=pane().grid_?columns_:1;if(action==Action::Left){if(pane().index_%stride==0)area_="places";else --pane().index_;}if(action==Action::Right)pane().index_=std::min(int(pane().rows_.size())-1,pane().index_+1);if(action==Action::Up){if(pane().index_<stride){area_="crumbs";controlIndex_=std::max(0,int(breadcrumbs().size())-1);}else pane().index_-=stride;}if(action==Action::Down){if(pane().index_+stride>=pane().rows_.size()){if(desktopPlaces_)controlIndex_=0;controls_=true;area_="controls";}else pane().index_+=stride;}}
    pane().index_=std::max(0,pane().index_);Q_EMIT changed();
}
}
