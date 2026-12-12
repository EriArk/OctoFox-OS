#include "CratesController.h"
#include <QFile>
#include <QJsonDocument>
#include <QJsonArray>
#include <QJsonObject>
#include <QFileInfo>
#include <QDebug>
#include <QSettings>
#include <algorithm>

namespace trainer {
namespace {
const QStringList legacyCrateIds{"whats-new","workshop","adventure","arcade","strategy","tools"};
// Signed older catalogues retain their project/package identities. Only their
// presentation groups are adapted to the current app-owned navigation.
void regroupLegacyCatalogue(CratesCatalogue& catalogue,const QStringList& gamingTools) {
    QStringList order;
    const auto append=[&](const QStringList& ids){for(const auto& id:ids)if(!order.contains(id))order<<id;};
    append(catalogue.contents.value("whats-new"));append(catalogue.contents.value("workshop"));
    QStringList remaining=catalogue.projects.keys();remaining.sort();append(remaining);
    const auto fresh=catalogue.contents.value("whats-new"),workshop=catalogue.contents.value("workshop");
    catalogue.contents.clear();catalogue.contents["whats-new"]=fresh;catalogue.contents["workshop"]=workshop;
    for(const auto& id:order) {
        const auto kind=catalogue.projects.value(id).value("kind").toString();
        const auto group=kind=="game"?"games":kind=="app"?"apps":"addons";
        catalogue.contents[group]<<id;
        if(gamingTools.contains(id)&&kind!="game")catalogue.contents["game-tools"]<<id;
    }
}
}
CratesController::CratesController(QObject* parent):QObject(parent) {
    connect(&installer_,&CratesInstaller::changed,this,[this]{
        if (desktop_ && !section_.isEmpty()) { refreshView(); return; }
        emit projectChanged();emit changed();
    });
    QFile data(":/crates/showcase.json");
    if(data.open(QIODevice::ReadOnly))crates_=QJsonDocument::fromJson(data.readAll()).array().toVariantList();
    QFile catalogue(":/crates/catalogue.json");
    if(catalogue.open(QIODevice::ReadOnly))loadCatalogue(catalogue.readAll());
    automaticCheck_.setInterval(15*60*1000);
    connect(&automaticCheck_,&QTimer::timeout,this,&CratesController::checkAutomaticUpdates);
    opening_.setSingleShot(true);
    connect(&opening_,&QTimer::timeout,this,[this]{opened_=true;emit changed();});
    catalogueDeadline_.setSingleShot(true);catalogueDeadline_.setInterval(20000);
    connect(&catalogueDeadline_,&QTimer::timeout,this,[this]{catalogueWorker_.kill();});
    connect(&catalogueWorker_,&QProcess::readyReadStandardOutput,this,[this]{
        catalogueBuffer_+=catalogueWorker_.readAllStandardOutput();
        if(catalogueBuffer_.size()>12*1024*1024)catalogueWorker_.kill();
    });
    connect(&catalogueWorker_,&QProcess::readyReadStandardError,this,[this]{catalogueWorker_.readAllStandardError();});
    connect(&catalogueWorker_,&QProcess::errorOccurred,this,[this](QProcess::ProcessError error){
        if(error==QProcess::FailedToStart){catalogueDeadline_.stop();syncStatus_="Catalogue unavailable";installer_.setOnline(false);emit changed();}
    });
    connect(&catalogueWorker_,&QProcess::finished,this,[this](int code,QProcess::ExitStatus status){
        catalogueDeadline_.stop();
        const auto response=QJsonDocument::fromJson(catalogueBuffer_).object();
        const bool applied=code==0&&status==QProcess::NormalExit&&!response.contains("error")&&applyCatalogue(response);
        if(networkSync_){
            installer_.setOnline(applied);
            if(applied&&automaticUpdates_)installer_.queueAutomaticUpdates();
            syncStatus_=applied?QString():QString("Offline · saved catalogue");
            qInfo()<<"Crates catalogue"<<(applied?response["result"].toString():QString("unavailable"))<<"revision"<<response["revision"].toInteger();
        }
        emit changed();
        if(pendingSync_&&(catalogueActive_||automaticUpdates_)){pendingSync_=false;refreshCatalogue(true);}
    });
}
CratesController::~CratesController(){catalogueWorker_.disconnect(this);if(catalogueWorker_.state()!=QProcess::NotRunning){catalogueWorker_.kill();catalogueWorker_.waitForFinished(1000);}}
void CratesController::configureCatalogue(const QString& helper,const QString& cache){
    catalogueHelper_=helper;catalogueCache_=cache;installer_.setOnline(false);
    // Loading the last authenticated snapshot never performs a network request.
    if(QFileInfo::exists(cache+"/current.json"))refreshCatalogue(false);
    automaticUpdates_=QSettings().value("crates/automaticUpdates",false).toBool();
    emit automaticUpdatesChanged();
    if(automaticUpdates_){automaticCheck_.start();QTimer::singleShot(30000,this,&CratesController::checkAutomaticUpdates);}
}
void CratesController::setAutomaticUpdates(bool enabled){
    if(automaticUpdates_==enabled)return;
    QSettings settings;settings.setValue("crates/automaticUpdates",enabled);settings.sync();
    if(settings.status()!=QSettings::NoError){emit preferenceError("Could not save automatic update preference.");return;}
    automaticUpdates_=enabled;
    if(enabled){automaticCheck_.start();checkAutomaticUpdates();}
    else {automaticCheck_.stop();installer_.stopAutomaticUpdates();}
    emit automaticUpdatesChanged();emit changed();
}
void CratesController::checkAutomaticUpdates(){
    if(!automaticUpdates_||catalogueHelper_.isEmpty())return;
    if(catalogueWorker_.state()!=QProcess::NotRunning){if(!networkSync_)pendingSync_=true;return;}
    refreshCatalogue(true);
}
void CratesController::enter(){
    if(catalogueActive_)return;catalogueActive_=true;
    if(catalogueHelper_.isEmpty())return;
    if(catalogueWorker_.state()!=QProcess::NotRunning){if(!networkSync_)pendingSync_=true;return;}
    refreshCatalogue(true);
}
void CratesController::refreshCatalogue(bool network){
    networkSync_=network;catalogueBuffer_.clear();
    if(network){syncStatus_="Refreshing…";emit changed();}
    catalogueWorker_.start("/usr/bin/python3",{catalogueHelper_,network?"sync":"load",catalogueCache_});
    catalogueDeadline_.start();
}
bool CratesController::applyCatalogue(const QJsonObject& response){
    const auto nextCrates=response["crates"].toArray().toVariantList();
    if(nextCrates.size()!=6)return false;
    QStringList ids;for(const auto& c:nextCrates)ids<<c.toMap()["id"].toString();
    QStringList currentIds;for(const auto& c:crates_)currentIds<<c.toMap()["id"].toString();
    const bool legacy=ids==legacyCrateIds;
    if(!legacy&&ids!=currentIds)return false;
    CratesCatalogue next;
    if(!CratesCatalogue::read(QJsonDocument(response["catalogue"].toObject()).toJson(),ids,next,catalogueCache_+"/assets"))return false;
    if(legacy)regroupLegacyCatalogue(next,catalogue_.contents.value("game-tools"));
    const auto crateId=current()["id"].toString(),projectId=project()["id"].toString();
    // The server supplies projects and packages, not replacement navigation labels.
    focus_=std::max(0,int(currentIds.indexOf(crateId)));catalogue_=std::move(next);
    desktopIds_.reset();
    if(detailOpen_ && !projectIds().contains(projectId)) closeDetail();
    if (detailOpen_) { actionsOpen_=confirmRemove_=false; pendingVersion_.clear(); }
    screenshotIndex_=0;
    installer_.useCatalogue(response["packages"].toArray().toVariantList(),catalogueCache_+"/current.json");
    refreshView();return true;
}
void CratesController::select(int index) {
    if(opened_ || opening() || index<0 || index>=crates_.size() || focus_==index)return;
    if (desktop_) {section_.clear();query_.clear();}
    focus_=index;refreshView();
}
void CratesController::open(int index,bool reducedMotion) {
    if(opened_ || index<0 || index>=crates_.size())return;
    // A restored Crates root stays offline at boot. Opening its first crate is
    // also an explicit user entry, without requiring a detour to another tab.
    enter();
    if (desktop_ && focus_==index) {opened_=true;emit changed();return;}
    if (desktop_) {section_.clear();query_.clear();reducedMotion=true;}
    if(opening()){opening_.stop();opened_=true;}
    else {focus_=index;if(reducedMotion||reducedMotion_)opened_=true;else opening_.start(210);}
    refreshView();
}
bool CratesController::loadCatalogue(const QByteArray& data) {
    QStringList ids;for(const auto& crate:crates_)ids<<crate.toMap()["id"].toString();
    CratesCatalogue next;
    if(!CratesCatalogue::read(data,ids,next)) {
        if(!CratesCatalogue::read(data,legacyCrateIds,next))return false;
        regroupLegacyCatalogue(next,catalogue_.contents.value("game-tools"));
    }
    catalogue_=std::move(next);closeDetail();refreshView();return true;
}
void CratesController::refreshView() {
    // QML may read projects synchronously during catalogueChanged.
    desktopIds_.reset();
    emit catalogueChanged();
    emit projectChanged();
    emit changed();
}
void CratesController::setDesktopBrowse(bool value) {
    if (desktop_==value) return;
    // Resizing across the compact breakpoint must not dismiss an open project.
    if (!section_.isEmpty()) {
        const auto id=detailOpen_ ? detailId_ : projectIds().value(projectIndex());
        const auto crate=std::find_if(crates_.cbegin(),crates_.cend(),[&](const QVariant& row){
            return catalogue_.contents.value(row.toMap()["id"].toString()).contains(id);
        });
        if (crate!=crates_.cend()) {
            focus_=int(crate-crates_.cbegin());
            selectedProjects_[current()["id"].toString()]=id;
        } else {closeDetail();opened_=false;}
    }
    desktop_=value;section_.clear();query_.clear();sort_=0;expanded_=false;
    if (opening()) {opening_.stop();opened_=true;}
    emit desktopChanged();
    refreshView();
}
void CratesController::setExpanded(bool value) {
    value=value && desktop_ && detailOpen_ && !actionsOpen_;
    if (expanded_!=value) {expanded_=value;emit changed();}
}
void CratesController::browse(int index,const QString& section) {
    if (!desktop_ || detailOpen_ || updatePrompt_ || index<0 || index>=crates_.size()) return;
    if (!section.isEmpty() && section!="installed" && section!="updates") return;
    enter();
    opening_.stop(); opened_=false;
    focus_=index; section_=section;query_.clear();
    refreshView();
}
void CratesController::cycleSort() {
    if (!desktop_ || detailOpen_ || updatePrompt_) return;
    sort_=(sort_+1)%3;
    refreshView();
}
void CratesController::editSearch() {
    if (desktop_ && !detailOpen_ && !updatePrompt_) emit searchRequested(query_);
}
void CratesController::applySearch(QString text) {
    if (!desktop_ || detailOpen_ || updatePrompt_) return;
    query_=text.trimmed().left(100);
    refreshView();
}
QString CratesController::selectionKey() const {
    return section_.isEmpty()?current()["id"].toString():"collection:"+section_;
}
QVariantMap CratesController::metadata(const QString& id) const {
    if (catalogue_.projects.contains(id)) return catalogue_.projects.value(id);
    if (desktop_ && !id.isEmpty()) {
        for (const auto& receipt:installer_.installed()) {
            const auto item=receipt.toMap();
            if (item["id"]==id) return {{"id",id},{"title",item.value("title",id)},{"kind",item["kind"]}};
        }
    }
    return {};
}
QStringList CratesController::projectIds() const {
    if (desktop_ && desktopIds_) return *desktopIds_;
    auto ids=catalogue_.contents.value(current()["id"].toString());
    if (!desktop_) return ids;
    if (!section_.isEmpty()) {
        ids.clear();
        const auto records=section_=="updates" ? availableUpdates() : installer_.installed();
        for (const auto& entry:records) ids<<entry.toMap()["id"].toString();
        ids.removeDuplicates();
    }
    if (!query_.isEmpty()) ids.removeIf([this](const QString& id) {
        const auto row=metadata(id);
        for (const auto key:{"title","creator","kind","summary"})
            if (row[key].toString().contains(query_,Qt::CaseInsensitive)) return false;
        return true;
    });
    if (sort_) std::stable_sort(ids.begin(),ids.end(),[this](const QString& a,const QString& b){
        const int cmp=QString::localeAwareCompare(metadata(a)["title"].toString(),metadata(b)["title"].toString());
        return cmp==0 ? a<b : sort_==2 ? cmp>0 : cmp<0;
    });
    desktopIds_=ids;
    return ids;
}
int CratesController::projectCount() const {return projectIds().size();}
int CratesController::projectIndex() const {
    return std::max(0,int(projectIds().indexOf(selectedProjects_.value(selectionKey()))));
}
QVariantMap CratesController::project() const {
    const auto ids=projectIds();
    const auto id=detailOpen_ ? detailId_ : ids.value(std::max(0,int(ids.indexOf(selectedProjects_.value(selectionKey())))));
    auto out=metadata(id);
    const auto state=installer_.state(out["id"].toString());
    for(auto i=state.begin();i!=state.end();++i)out[i.key()]=i.value();
    if(!state["packageReleases"].toList().isEmpty())out["releases"]=state["packageReleases"];
    return out;
}
QString CratesController::primaryLabel() const {
    const auto p=project();if(p["busy"].toBool())return "View progress";
    if(p["updateAvailable"].toBool())return "Update";
    if(!p["installedVersion"].toString().isEmpty())return p["kind"]=="game"?"Play":"Open";
    if(p["releases"].toList().value(0).toMap()["compatibility"]=="incompatible")return "Not compatible";
    if(p["offline"].toBool())return "Connect to download";
    return p["canInstall"].toBool()?"Download":"Package coming soon";
}
QVariantList CratesController::availableUpdates() const {
    QVariantList updates;
    for(const auto& value:installer_.installed()) {
        const auto receipt=value.toMap();
        const auto id=receipt["id"].toString();
        const auto state=installer_.state(id);
        if(state["updateAvailable"].toBool())
            updates.append(QVariantMap{{"id",id},{"title",receipt.value("title",id)},{"version",state["availableVersion"]}});
    }
    return updates;
}
int CratesController::updateCount() const {return availableUpdates().size();}
void CratesController::updateAll(){
    if(!updateCount())return;
    for(const auto& p:installer_.installed()){
        const auto state=installer_.state(p.toMap()["id"].toString());
        if(state["updateAvailable"].toBool()&&state["packageReleases"].toList().value(0).toMap()["compatibility"]!="supported"){
            updatePrompt_=true;updateChoice_=0;emit changed();return;
        }
    }
    confirmUpdates(true);
}
void CratesController::confirmUpdates(bool accept){
    updatePrompt_=false;emit changed();if(!accept)return;
    for(const auto& p:installer_.installed()){const auto id=p.toMap()["id"].toString();if(installer_.state(id)["updateAvailable"].toBool())installer_.request(id);}
    emit downloadsRequested();
}
bool CratesController::primaryEnabled() const {const auto p=project();return p["busy"].toBool()||p["canInstall"].toBool()||!p["installedVersion"].toString().isEmpty();}
void CratesController::primary(){
    if(!detailOpen_||!primaryEnabled())return;const auto p=project();
    if(p["busy"].toBool()){emit downloadsRequested();return;}
    if(p["updateAvailable"].toBool()){requestPackage();return;}
    if(!p["installedVersion"].toString().isEmpty()){emit launchRequested(p["id"].toString(),p["kind"].toString());return;}
    requestPackage();
}
void CratesController::requestPackage(const QString& version){
    const auto p=project();const auto rows=p["releases"].toList();QVariantMap release;
    for(const auto& row:rows){const auto r=row.toMap();if(version.isEmpty()||r["version"]==version){release=r;break;}}
    if(release.isEmpty()||!p["canInstall"].toBool()||(release.contains("canRun")&&!release["canRun"].toBool()))return;
    if(release["compatibility"]=="incompatible")return;
    if(release["compatibility"]=="untested"){
        pendingVersion_=release["version"].toString();actionsOpen_=true;actionIndex_=0;
        emit projectChanged();emit changed();return;
    }
    installer_.request(p["id"].toString(),release["version"].toString());emit downloadsRequested();
}
QVariantList CratesController::actions() const {
    if(!pendingVersion_.isEmpty())return {QVariantMap{{"id","confirm-install"},{"label","Install anyway · untested"}},QVariantMap{{"id","back"},{"label","Cancel"}}};
    if(confirmRemove_)return {QVariantMap{{"id","confirm-remove"},{"label","Remove"}},QVariantMap{{"id","back"},{"label","Cancel"}}};
    return {};
}
void CratesController::showActions(){
    if(!detailOpen_)return;
    if(actionsOpen_){back();return;}
    if(!canRemove())return;
    actionsOpen_=confirmRemove_=true;pendingVersion_.clear();actionIndex_=1;
    emit projectChanged();emit changed();
}
void CratesController::activateAction(int i){
    if(!actionsOpen_||i<0||i>=actions().size())return;
    const auto action=actions().value(i).toMap()["id"].toString();const auto id=project()["id"].toString();
    if(action=="confirm-install")installer_.request(id,pendingVersion_);
    if(action=="confirm-remove"){
        if(!canRemove()){back();return;}
        installer_.request(id,{},"remove");
    }
    actionsOpen_=confirmRemove_=false;
    pendingVersion_.clear();
    if(action=="confirm-install"||action=="confirm-remove")emit downloadsRequested();
    emit projectChanged();emit changed();
}
QVariantList CratesController::projects() const {
    QVariantList rows;const auto ids=projectIds();
    const int offset=desktop_?0:page()*6;
    const int end=desktop_?int(ids.size()):std::min(offset+6,int(ids.size()));
    for(int i=offset;i<end;++i) {
        auto row=metadata(ids[i]);row["index"]=i;rows<<row;
    }
    return rows;
}
QVariantList CratesController::downloadTasks() const {
    auto rows=installer_.tasks();
    for(auto& value:rows){auto row=value.toMap();const auto project=catalogue_.projects.value(row["id"].toString());
        if(!project.isEmpty()){
            row["description"]=project["summary"].toString().isEmpty()?project["description"]:project["summary"];
            if(row["picture"].toString().isEmpty())row["picture"]=project["hero"];
        }value=row;
    }return rows;
}
void CratesController::selectProject(int index) {
    const auto id=selectionKey();const auto ids=projectIds();
    if(!opened_ || detailOpen_ || index<0 || index>=ids.size())return;
    if(selectedProjects_.value(id)==ids[index])return;
    const int oldPage=page();selectedProjects_[id]=ids[index];
    if(!desktop_ && page()!=oldPage)emit catalogueChanged();
    emit projectChanged();emit changed();
}
void CratesController::openProject(int index) {
    if(!opened_ || detailOpen_ || index<0 || index>=projectCount())return;
    selectProject(index);
    detailId_=projectIds().value(index);
    detailOpen_=true;screenshotIndex_=0;emit projectChanged();emit changed();
}
void CratesController::closeDetail(){detailId_.clear();expanded_=false;detailOpen_=actionsOpen_=confirmRemove_=false;pendingVersion_.clear();emit changed();}
void CratesController::turnPage(int delta) {
    if(!opened_ || detailOpen_ || projectCount()==0)return;
    const int next=std::clamp(page()+delta,0,pageCount()-1);
    if (desktop_) selectProject(std::clamp(projectIndex()+delta*std::max(1,gridColumns_),0,projectCount()-1));
    else selectProject(std::min(next*6+projectIndex()%6,projectCount()-1));
}
void CratesController::selectScreenshot(int i){if(detailOpen_&&i>=0&&i<project()["screenshots"].toList().size()){screenshotIndex_=i;emit changed();}}
void CratesController::back(){
    if(expanded_){setExpanded(false);return;}
    if(updatePrompt_){confirmUpdates(false);return;}
    if(actionsOpen_){actionsOpen_=confirmRemove_=false;pendingVersion_.clear();emit projectChanged();emit changed();return;}
    if(detailOpen_){closeDetail();return;}
    opening_.stop();opened_=false;emit changed();
}
void CratesController::leave(bool preserveSelection){
    catalogueActive_=pendingSync_=false;
    if(updatePrompt_)confirmUpdates(false);
    if(opening()){opening_.stop();if(preserveSelection)opened_=true;}
    if(!preserveSelection)closeDetail();
    else {actionsOpen_=confirmRemove_=false;pendingVersion_.clear();}
}
bool CratesController::dispatch(Action action) {
    if(updatePrompt_){
        if(action==Action::Back)confirmUpdates(false);
        else if(action==Action::Left||action==Action::Right){updateChoice_=action==Action::Right?1:0;emit changed();}
        else if(action==Action::Confirm)confirmUpdates(updateChoice_==1);
        return true;
    }
    if(!opened_&&action==Action::ContextMenu&&updateCount()>0){updateAll();return true;}
    if (desktop_ && expanded_) {
        if (action==Action::Back || action==Action::Confirm) setExpanded(false);
        if (action==Action::Left) selectScreenshot(screenshotIndex_-1);
        if (action==Action::Right) selectScreenshot(screenshotIndex_+1);
        return true;
    }
    if (desktop_ && !detailOpen_) {
        if (action==Action::Secondary) {editSearch();return true;}
        if (action==Action::ChangeView) {cycleSort();return true;}
        if (action==Action::Back && !opened_) {
            if (!query_.isEmpty()) {applySearch({});return true;}
            if (!section_.isEmpty()) {browse(focus_,{});return true;}
        }
        if (!opened_ && (action==Action::Down || action==Action::Confirm)) {open(focus_,true);return true;}
        if (opened_ && action==Action::Up && projectIndex()<gridColumns_) {back();return true;}
    }
    if(action==Action::Back){if(!opened_&&!opening())return false;back();return true;}
    if(detailOpen_) {
        if (desktop_ && action==Action::Secondary && !actionsOpen_ && (!project()["screenshots"].toList().isEmpty() || !project()["hero"].toString().isEmpty()))setExpanded(true);
        else if(action==Action::ContextMenu)showActions();
        else if(actionsOpen_){
            if(action==Action::Up)actionIndex_=std::max(0,actionIndex_-1);
            if(action==Action::Down)actionIndex_=std::min(int(actions().size())-1,actionIndex_+1);
            if(action==Action::Confirm)activateAction(actionIndex_);
            emit changed();
        }
        else {
            if(action==Action::Confirm)primary();
            if(action==Action::Left)selectScreenshot(screenshotIndex_-1);
            if(action==Action::Right)selectScreenshot(screenshotIndex_+1);
            if(action==Action::Up||action==Action::ScrollUp)emit detailScrollRequested(-70);
            if(action==Action::Down||action==Action::ScrollDown)emit detailScrollRequested(70);
        }
        return true;
    }
    if(opened_) {
        if(action==Action::Confirm)openProject(projectIndex());
        else if(action==Action::ScrollUp)turnPage(-1);
        else if(action==Action::ScrollDown)turnPage(1);
        else if(projectCount()>0) {
            int i=projectIndex();
            if(action==Action::Left)--i;
            if(action==Action::Right)++i;
            const int step=desktop_?std::max(1,gridColumns_):3;
            if(action==Action::Up)i-=step;
            if(action==Action::Down)i=std::min(i+step,projectCount()-1);
            selectProject(i);
        }
        return true;
    }
    if(action==Action::Confirm){open(focus_);return true;}
    if(opening()||crates_.isEmpty())return true;
    int next=focus_;
    const int columns=std::max(1,columns_);
    if(action==Action::Left)next=std::max((focus_/columns)*columns,focus_-1);
    if(action==Action::Right)next=std::min(std::min((focus_/columns)*columns+columns-1,int(crates_.size())-1),focus_+1);
    if(action==Action::Down&&focus_+columns<int(crates_.size()))next=focus_+columns;
    if(action==Action::Up&&focus_>=columns)next=focus_-columns;
    select(next);return true;
}
}
