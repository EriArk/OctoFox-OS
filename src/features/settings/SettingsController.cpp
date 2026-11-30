#include "SettingsController.h"
#include "DisplayScale.h"
#include "integrations/adventure/standalone/NintendoOnline.h"
#include "features/library/ScrapeController.h"
#include "features/crates/CratesController.h"
#include "core/experience/ExperienceProviders.h"
#include <algorithm>
#include <QSettings>
#include <QCryptographicHash>
#include <QDesktopServices>

namespace trainer {
void SettingsController::setCrates(CratesController* value){
    crates_=value;
    connect(value,&CratesController::automaticUpdatesChanged,this,&SettingsController::changed);
    connect(value,&CratesController::preferenceError,this,[this](QString message){error_=message;emit changed();});
}
namespace {
const QStringList pageIds{"appearance","audio","media","feedback","trainer","system","credits","controller","library","saves","connections","clock","nearby","communication","scraper","software","game-input","online-services","desktop-windows","monitors","input-devices","sound-devices","default-apps","power-profiles","system-tools","autostart","portal-access","linux-users","storage-devices","system-proxy"};
const QList<QList<int>> sectionPages{{0,2},{1,7,16,10,3},{4,13,12,26,27},{8,9,14,17},{15,22,25},{5,11,6,23,24,28},{18,19,20,21,29}};
}
QVariantList SettingsController::sections() const {
    return {QVariantMap{{"id","personalization"},{"title","Personalization"}},QVariantMap{{"id","device"},{"title","Device"}},
        QVariantMap{{"id","accounts"},{"title","Accounts & communication"}},QVariantMap{{"id","games"},{"title","Games & library"}},
        QVariantMap{{"id","software"},{"title","Installed software"}},QVariantMap{{"id","system"},{"title","System"}},QVariantMap{{"id","desktop"},{"title","Desktop & devices"}}};
}
int SettingsController::sectionIndex() const {
    for(int i=0;i<sectionPages.size();++i)if(sectionPages[i].contains(category_))return i;
    return 4;
}
QString SettingsController::categoryId() const {return pageIds.value(category_,"software");}
QVariantList SettingsController::pages() const {
    QVariantList result;
    for(const int page:sectionPages[sectionIndex()])result.append(QVariantMap{{"id",pageIds[page]},{"title",categories()[page]}});
    return result;
}
void SettingsController::selectSection(int index) {
    if(updates_.confirming() || updates_.transitionPending())return;
    index=std::clamp(index,0,int(sectionPages.size())-1);
    if(index==4) {if(storage_.busy()||clock_.busy())return;clock_.leave();communication_.leave();storage_.close();updatesOpen_=false;updates_.closeNotes();category_=15;row_=0;pane_=false;emit changed();}
    else selectCategory(sectionPages[index][0],false);
}
QVariantList SettingsController::searchPages(const QString& query) const {
    const QString needle=query.trimmed();
    QVariantList matches;
    if (needle.isEmpty()) return matches;
    const QStringList keywords{"theme color size brightness TV","volume speaker microphone","video preview","haptics vibration","profile name avatar","update diagnostics","license","gamepad calibration mapping","games storage SD ROM","save backup","network Wi-Fi Bluetooth Ethernet","timezone date region","LAN multiplayer","voice chat friends","metadata art","apps crates updates","bindings controller games","accounts matchmaking","overlay workspace tile floating","monitor scale rotate resolution refresh display mirror HDR VRR adaptive sync","keyboard mouse pointer touchpad layout repeat","application mixer audio microphone recording output input","preferred browser mail document MIME PDF","battery performance balanced power saver","VPN network disks drives permissions passwords software distribution updates","login startup applications","privacy permission camera portal access","Linux user account name automatic login autologin","storage eject mount removable cache thumbnails cleanup","proxy PAC HTTP HTTPS network"};
    const auto names=categories();
    for (int i=0;i<pageIds.size();++i) {
        if ((names.value(i)+" "+keywords.value(i)).contains(needle,Qt::CaseInsensitive))
            matches.append(QVariantMap{{"title",names.value(i)},{"id",pageIds[i]}});
    }
    return matches;
}
void SettingsController::selectPage(const QString& id,bool enter) {const int index=pageIds.indexOf(id);if(index>=0)selectCategory(index,enter);}
SettingsController::SettingsController(QObject* parent):QObject(parent),updates_(this) {
    connect(&updates_,&SoftwareUpdateController::changed,this,&SettingsController::changed);
    connect(&updates_,&SoftwareUpdateController::backRequested,this,[this]{updatesOpen_=false;row_=4;pane_=true;emit changed();});
}
void SettingsController::openUpdates() {category_=5;pane_=true;updatesOpen_=true;updates_.closeNotes();emit changed();}
QString SettingsController::displayProfile() const {
    const auto value = QSettings().value("display/profile", "auto").toString();
    return QStringList{"auto", "handheld", "desktop", "tv"}.contains(value) ? value : "auto";
}
void SettingsController::setMediaOwner(const QString& owner){mediaPrefix_="media/"+QString::fromLatin1(QCryptographicHash::hash(owner.toUtf8(),QCryptographicHash::Sha256).toHex())+"/";emit changed();}
bool SettingsController::previewSound() const{return QSettings().value(mediaPrefix_+"sound",false).toBool();}
int SettingsController::previewDelay() const{return std::clamp(QSettings().value(mediaPrefix_+"delay",1800).toInt(),1500,3000);}
int SettingsController::interfaceScale() const {
    return std::clamp(QSettings().value("display/interfaceScale", 100).toInt(), 75, 150);
}
double SettingsController::displayDensity(double sw, double sh, double ww, double wh,
        const QString& profile, int percent) const {
    return trainer::displayDensity(sw, sh, ww, wh, profile, percent);
}
void SettingsController::adjustDisplay(int row, int direction) {
    if(category_==7 && input_ && input_->connected() && direction && (row==0 || (advancedController_ && row>=3 && row<=6))) {
        auto p=input_->profile();
        if(row==0) {
            const QStringList layouts{"auto","xbox","playstation","nintendo"};
            const auto current=std::max(qsizetype(0),layouts.indexOf(p["family"].toString()));
            p["family"]=layouts[(current+layouts.size()+(direction<0?-1:1))%layouts.size()];
            p["confirm"]="auto";
        }
        if(row==3) {const QStringList values{"auto","east","south"};p["confirm"]=values[(values.indexOf(p["confirm"].toString())+values.size()+(direction<0?-1:1))%values.size()];}
        if(row==4)p["deadzone"]=std::clamp(p["deadzone"].toInt()+(direction<0?-5:5),5,40);
        if(row==5)p["invertX"]=!p["invertX"].toBool();
        if(row==6)p["invertY"]=!p["invertY"].toBool();
        input_->setProfile(p);return;
    }
    if(!saving_ && category_==1 && row==1 && direction) {
        QSettings settings;const int volume=std::clamp(settings.value("achievements/volume",65).toInt(),0,100);
        settings.setValue("achievements/volume",std::clamp(volume+(direction<0?-5:5),0,100));settings.sync();
        error_=settings.status()==QSettings::NoError?QString():QString("Could not save sound settings");
        emit changed();return;
    }
    if (saving_ || category_ != 0 || (row != 3 && row != 4) || !direction) return;
    pane_ = true; row_ = row;
    QSettings settings;
    if (row == 3) {
        const QStringList profiles{"auto", "handheld", "desktop", "tv"};
        settings.setValue("display/profile", profiles[(profiles.indexOf(displayProfile()) + (direction < 0 ? profiles.size()-1 : 1)) % profiles.size()]);
    } else settings.setValue("display/interfaceScale", std::clamp(interfaceScale() + (direction < 0 ? -5 : 5), 75, 150));
    settings.sync();
    error_ = settings.status() == QSettings::NoError ? QString() : QStringLiteral("Could not save display settings");
    emit changed();
}
void SettingsController::resetDisplayScale() { setInterfaceScale(100); }
void SettingsController::setInterfaceScale(int percent) {
    if(saving_)return;
    QSettings settings; settings.setValue("display/interfaceScale", std::clamp(percent,75,150)); settings.sync();
    error_ = settings.status() == QSettings::NoError ? QString() : QStringLiteral("Could not save display settings");
    emit changed();
}
void SettingsController::configureNearby(NativeActivityProvider* value) {
    if(nearby_==value)return;
    if(nearby_)disconnect(nearby_,nullptr,this,nullptr);
    nearby_=value;if(value)connect(value,&NativeActivityProvider::changed,this,&SettingsController::changed);
    emit changed();
}
void SettingsController::setLibraryScanState(bool available,bool busy,const QString& result) {
    if(libraryAvailable_==available&&libraryScanning_==busy&&(result.isEmpty()||libraryStatus_==result))return;
    libraryAvailable_=available;libraryScanning_=busy;
    if(!result.isEmpty())libraryStatus_=result;
    else if(busy)libraryStatus_="Scanning library";
    emit changed();
}
bool SettingsController::scanLibraryAtStartup() const {return QSettings().value("library/scanAtStartup",true).toBool();}
void SettingsController::reload() { if (repository_ && !saving_) { value_ = repository_->preferences(); emit changed(); } }
void SettingsController::activate(int index) {
    if(index<0 || index>3 || saving_) return;
    auto candidate = value_;
    if (index == 0) { cycleAppearance(); return; }
    else if(index==3) candidate.videoPreviews=!candidate.videoPreviews;
    else if(index==2) candidate.worldEditing=!candidate.worldEditing;
    else candidate.reducedMotion = !candidate.reducedMotion;
    error_.clear(); saving_ = true; emit changed();
    const auto completed = [this, candidate](const QString& error) {
        saving_ = false; error_ = error;
        if (error.isEmpty()) value_ = candidate;
        else emit messageRequested(error);
        emit changed();
    };
    if (repository_) repository_->savePreferences(candidate, this, completed); else completed({});
}
QVariantList SettingsController::controls() const {
    const auto row = [](const QString& title, const char* kind, const QString& detail) {
        return QVariantMap{{"title",title},{"kind",kind},{"detail",detail}};
    };
    switch(category_) {
    case 0: return {row("Appearance","theme",theme()=="dark"?"Dark":theme()=="light"||theme()=="turquoise"?"Turquoise · Light":theme().left(1).toUpper()+theme().mid(1)+" · Light"),row("Reduced motion","toggle",reducedMotion()?"On":"Off"),row("Brightness","brightness",""),row("Display profile","stepper",displayProfile()=="auto"?"Auto · system density":displayProfile()=="tv"?"TV · larger controls":displayProfile()=="desktop"?"Desktop":"Handheld"),row("Interface size","stepper",QString::number(interfaceScale())+"%"),row("Reset interface size","action","Restore 100%")};
    case 1: { const int volume=std::clamp(QSettings().value("achievements/volume",65).toInt(),0,100);
        return {row("Volume","volume",""),row("Achievement jingle","stepper",volume?QString::number(volume)+"%":"Off"),row("Background music","unavailable","Music playback is not available yet")}; }
    case 2: return {row("Video previews","toggle",videoPreviews()?"On · local files only":"Off"),row("Preview sound","action",previewSound()?"On":"Muted"),row("Preview delay","action",QString::number(previewDelay()/1000.0,'f',1)+" seconds"),row("Adventure pictures","status","Clean exit pictures on Home and in Choose Adventure"),row("Field Guide illustrations","status","Illustrations and animated companions")};
    case 3: return {row("Charger vibration","unavailable","Patterns have not been verified on this handheld"),row("Device lighting","unavailable","Lighting support has not been verified")};
    case 4: return {row("Local profile","action","Offline name and emblem"),row("RetroAchievements","action","Manage your account"), trainersAvailable_ ? row("Trainers","action","Choose a player or create a Trainer") : row("Separate Trainers & PIN","unavailable","Not available yet"),row("Trainer PIN",trainersAvailable_?"action":"unavailable","Set, change or remove your PIN"),row("Family code",trainersAvailable_?"action":"unavailable","A parent can reset forgotten PINs"),row(backendAction_,"action",backendDetail_)};
    case 5: return {row("Refresh status","action",""),row("Restart","action",""),row("Power off","action",""),row("System health & game setup","action","Runtime, BIOS and a private support report"),row("Updates","action","OctoFox OS Software")};
    case 6: return {row(tr("AbyssTail website"),"action",tr("Projects, news and help")),
        row(tr("Join our Discord"),"action",tr("Find the official invitation on our contact page"))};
    case 7: {
        const auto p=input_?input_->profile():ControllerProfile{}.json();
        const char* kind=input_&&input_->connected()?"stepper":"unavailable";
        const QMap<QString,QString> names{{"auto","Automatic"},{"nintendo","Switch"},{"xbox","Xbox"},{"playstation","PlayStation"},{"steam","Steam"},{"generic","Generic"}};
        const auto family=p["family"].toString();
        QString layout=names.value(family);
        if(family=="auto" && input_ && input_->connected())layout+=" · "+names.value(input_->family());
        QVariantList rows{row("Controller layout",kind,layout),
            row("Advanced controls","action",advancedController_?"Hide calibration and overrides":"Calibration and overrides")};
        if(advancedController_) {
            rows.append(row("Calibrate sticks & triggers",input_&&input_->connected()?"action":"unavailable",""));
            rows.append(row("Confirm button",kind,p["confirm"].toString()+" · "+(input_?input_->glyph("A"):QString())));
            rows.append(row("Stick dead zone",kind,QString::number(p["deadzone"].toInt())+"%"));
            rows.append(row("Invert left stick X",kind,p["invertX"].toBool()?"On":"Off"));
            rows.append(row("Invert left stick Y",kind,p["invertY"].toBool()?"On":"Off"));
            rows.append(row("Reset this controller",input_&&input_->connected()?"action":"unavailable","Restore automatic layout and default calibration"));
            rows.append(row("Test controller","action","View live buttons and sticks"));
        }
        return rows;
    }
    case 8: {
        QVariantList result{row("Collections","action","Create and edit your game collections")};
        result.append(row(libraryScanning_?"Scanning library…":"Scan library now",
            libraryAvailable_ && !libraryScanning_?"action":"unavailable",
            libraryScanning_?libraryStatus_:libraryAvailable_?"One scan for added games and changed artwork":"Connect your game library first"));
        result.append(row("Game storage",storage_.apply?"action":"unavailable",storage_.root()));
        result.append(row("ScreenScraper","action","Account, downloads and artwork display"));
        if(legacyTrash_)result.append(row("Previous game trash","action","Restore games removed by an earlier version"));
        result.append(row("Library scanning","action",scanLibraryAtStartup()?"Once at startup · manual scan also available":"Manual only · use the saved catalogue"));
        result.append(row("Game preparation","action","Missing BIOS, firmware and Online files · choose and import"));
        return result;
    }
    case 9: return {row("Read-only saves",savePolicy_?"toggle":"unavailable",readOnlySaves()?"On - reading and backups only":"Off - allow confirmed save changes")};
    case 10: return {}; // NetworkController owns the inline connections pane.
    case 12: {
        auto value=row("Visible to nearby Trainers",nearby_?"toggle":"unavailable",nearby_ && nearby_->visibleNearby()?"On":"Off");
        value["checked"]=nearby_ && nearby_->visibleNearby();return {value};
    }
    case 15: {
        auto automatic=row("Automatic Crates updates",crates_?"toggle":"unavailable",crates_&&crates_->automaticUpdates()?"On · updates wait until you finish playing":"Off · update manually in Crates");
        automatic["checked"]=crates_&&crates_->automaticUpdates();
        return {row("Apps","action","Open installed applications"),row("Crates","action","Manage installed Crates and their data"),automatic};
    }
    case 16: return gameInput_.rows();
    case 17: return onlineControls();
    default: return {};
    }
}
QVariantList SettingsController::onlineControls() const {
    const auto s=nintendoOnline::setup(nintendoPlatform_,nintendoDirectory_);
    const auto row=[](QString title,QString detail){return QVariantMap{{"title",title},{"kind","action"},{"detail",detail}};};
    return {row("Console",nintendoPlatform_=="wii"?"Wii":nintendoPlatform_=="n3ds"?"Nintendo 3DS":"Wii U"),
        row("Online service",s.service=="off"?"Not selected":s.service),row("Set up Online","Open the service's setup guide"),
        row("Preparation confirmed",s.prepared?"Yes":"Not prepared"),row("Check Online setup","Check files and account settings")};
}
void SettingsController::selectOnlinePlatform(const QString& platform){if(!QStringList{"wii","n3ds","wiiu"}.contains(platform)||nintendoPlatform_==platform)return;nintendoPlatform_=platform;nintendoStatus_.clear();emit changed();}
void SettingsController::onlineAction(int index) {
    index=std::clamp(index,0,4);
    auto s=nintendoOnline::setup(nintendoPlatform_,nintendoDirectory_);QSettings preferences;
    const auto key="nintendo-online/"+nintendoPlatform_;
    if(index==0){const QStringList platforms{"wii","n3ds","wiiu"};nintendoPlatform_=platforms[(platforms.indexOf(nintendoPlatform_)+1)%3];nintendoStatus_.clear();}
    if(index==1){const auto values=nintendoOnline::services(nintendoPlatform_);preferences.setValue(key+"/service",values[(values.indexOf(s.service)+1)%values.size()]);nintendoStatus_.clear();}
    if(index==2)emit onlineGuideRequested(nintendoOnline::guide(nintendoPlatform_,s.service));
    if(index==3&&s.service!="off"){preferences.setValue(key+"/prepared/"+s.service,!s.prepared);nintendoStatus_.clear();}
    if(index==4){nintendoStatus_=nintendoOnline::check(s);if(nintendoStatus_.isEmpty())nintendoStatus_="Files prepared. Service sign-in is not verified in this session.";}
    preferences.sync();if(preferences.status()!=QSettings::NoError)nintendoStatus_="Could not save Online service preferences.";
    if(index==1||index==3||index==4)emit onlineServicesChanged();emit changed();
}
void SettingsController::selectCategory(int index, bool enter) {
    if(storage_.busy() || clock_.busy() || updates_.confirming() || updates_.transitionPending())return;
    updatesOpen_=false;updates_.closeNotes();
    clock_.leave();
    if(index!=13)communication_.leave();
    storage_.close();
    advancedController_ = false;
    category_ = std::clamp(index,0,int(pageIds.size())-1); row_=category_==5?4:0; pane_=enter;
    if(category_==16 && !gameInput_.editing())gameInput_.begin();
    if(category_==11)clock_.begin();
    if(category_==13)communication_.begin();
    emit changed();
}
void SettingsController::activateRow(int index) {
    if(updatesOpen_){updates_.activate(index);return;}
    if(category_==16){gameInput_.activate(index);return;}
    if(category_==14&&scraper_){scraper_->activateSetting(index);return;}
    if(category_==13){communication_.activate(index);return;}
    if(category_==11){clock_.activate(index);return;}
    if(category_==17) {
        pane_=true;row_=std::clamp(index,0,4);
        onlineAction(row_);return;
    }
    if(storage_.isOpen()){storage_.activate(index);return;}
    if(saving_)return;
    pane_=true; row_=std::clamp(index,0,std::max(0,int(controls().size())-1));
    if(category_==6) {
        const QUrl url(row_==0?QStringLiteral("https://abysstail.art/"):QStringLiteral("https://abysstail.art/#contacts"));
        error_.clear();
        if(openCommunityLink) error_=openCommunityLink(url);
        else if(!QDesktopServices::openUrl(url)) error_=tr("Could not open the browser. Check that a web browser is installed and try again.");
    }
    else if(category_==0 && row_<2) activate(row_);
    else if(category_==0 && row_==2) emit quickAdjustment(1,Action::Confirm);
    else if(category_==0 && (row_==3 || row_==4)) { adjustDisplay(row_,1); return; }
    else if(category_==0 && row_==5) resetDisplayScale();
    else if(category_==1 && row_==0) emit quickAdjustment(0,Action::Confirm);
    else if(category_==1 && row_==1) {adjustDisplay(1,1);return;}
    else if(category_==2 && row_==0) activate(3);
    else if(category_==2 && (row_==1||row_==2)){QSettings s;if(row_==1)s.setValue(mediaPrefix_+"sound",!previewSound());else s.setValue(mediaPrefix_+"delay",previewDelay()>=3000?1500:std::min(3000,previewDelay()+500));s.sync();if(s.status()!=QSettings::NoError)error_="Could not save preview preferences.";}
    else if(category_==4) emit trainerRequested(row_);
    else if(category_==5 && row_==3) emit healthRequested();
    else if(category_==5 && row_==4)openUpdates();
    else if(category_==5) emit deviceRequested(row_);
    else if(category_==7 && row_==1) advancedController_=!advancedController_;
    else if(category_==7 && row_==2 && input_) input_->beginCapture("center");
    else if(category_==7 && row_==7 && input_ && input_->connected()) input_->resetProfile();
    else if(category_==7 && row_==8) emit controllerRequested();
    else if(category_==7) adjustDisplay(row_,1);
    else if(category_==8 && row_==0) emit collectionsRequested();
    else if(category_==8 && row_==1 && libraryAvailable_ && !libraryScanning_) emit libraryRefreshRequested();
    else if(category_==8 && row_==2) storage_.begin();
    else if(category_==8 && row_==3) selectCategory(14);
    else if(category_==8 && row_==4 && legacyTrash_) emit trashRequested();
    else if(category_==8 && row_==(legacyTrash_?5:4)) {
        QSettings settings;settings.setValue("library/scanAtStartup",!scanLibraryAtStartup());settings.sync();
        error_=settings.status()==QSettings::NoError?QString():QString("Could not save scanning preference");
    }
    else if(category_==8 && row_==(legacyTrash_?6:5))emit gamePreparationRequested();
    else if(category_==9 && savePolicy_) {
        saving_=true;error_.clear();
        savePolicy_->setReadOnly(!readOnlySaves(),this,[this](const QString& error){saving_=false;error_=error;emit changed();});
    }
    else if(category_==12 && nearby_)nearby_->setVisibleNearby(!nearby_->visibleNearby());
    else if(category_==15){if(row_==2&&crates_)crates_->setAutomaticUpdates(!crates_->automaticUpdates());else if(row_<2)emit softwareRequested(row_==0?"apps":"crates");}
    emit changed();
}
void SettingsController::cycleAppearance(int direction) {
    if(saving_ || !direction)return;
    const QStringList choices{"turquoise","red","green","blue","orange","dark"};
    const auto current=theme()=="light"?QString("turquoise"):theme();
    auto candidate=value_;
    candidate.theme=choices[(qMax(0,int(choices.indexOf(current)))+choices.size()+(direction<0?-1:1))%choices.size()];
    error_.clear();saving_=true;emit changed();
    const auto completed=[this,candidate](const QString& error){saving_=false;error_=error;if(error.isEmpty())value_=candidate;else emit messageRequested(error);emit changed();};
    if(repository_)repository_->savePreferences(candidate,this,completed);else completed({});
}
void SettingsController::cycleTheme(int direction) {
    if(saving_) return;
    auto candidate=value_;
    candidate.theme=theme()=="dark"?"light":"dark";
    error_.clear();saving_=true;emit changed();
    const auto completed=[this,candidate](const QString& error){saving_=false;error_=error;if(error.isEmpty())value_=candidate;else emit messageRequested(error);emit changed();};
    if(repository_) repository_->savePreferences(candidate,this,completed); else completed({});
}
void SettingsController::dispatch(Action action) {
    if(updatesOpen_){updates_.dispatch(action);return;}
    if(category_==16 && pane_ && (gameInput_.editing() || (action!=Action::PreviousFace && action!=Action::NextFace))){gameInput_.dispatch(action);return;}
    if(action==Action::PreviousFace || action==Action::NextFace) {
        const auto pages=sectionPages[sectionIndex()];
        if(!pages.isEmpty())selectCategory(pages[(pages.indexOf(category_)+pages.size()+(action==Action::PreviousFace?-1:1))%pages.size()],pane_);
        return;
    }
    if(category_==14&&pane_&&scraper_){scraper_->dispatchSettings(action);return;}
    if(category_==13 && pane_){communication_.dispatch(action);return;}
    if(clock_.busy())return;
    if(category_==11 && pane_){clock_.dispatch(action);return;}
    if(storage_.isOpen()){storage_.dispatch(action);return;}
    if(action==Action::Back) {
        if(pane_) {pane_=false;emit changed();} else emit closeRequested();
        return;
    }
    if(!pane_) {
        if(action==Action::Up) selectSection(sectionIndex()-1);
        else if(action==Action::Down) selectSection(sectionIndex()+1);
        else if(action==Action::Confirm || action==Action::Right) {pane_=true;emit changed();}
        return;
    }
    if(category_>=18) {
        const QMap<Action,int> keys{{Action::Up,Qt::Key_Up},{Action::Down,Qt::Key_Down},{Action::Left,Qt::Key_Left},{Action::Right,Qt::Key_Right},{Action::Confirm,Qt::Key_Space}};
        if (keys.contains(action)) emit formKey(keys[action]);
        return;
    }
    if(category_==5 && (action==Action::Up || action==Action::Down)) {
        const QList<int> order{4,0,3,1,2};
        row_=order[std::clamp(order.indexOf(row_)+(action==Action::Up?-1:1),qsizetype(0),order.size()-1)];
    } else {
        if(action==Action::Up) row_=std::max(0,row_-1);
        if(action==Action::Down) row_=std::min(int(controls().size())-1,row_+1);
    }
    if(action==Action::Confirm) {activateRow(row_);return;}
    if(action==Action::Left || action==Action::Right) {
        if(category_==7) {adjustDisplay(row_,action==Action::Left?-1:1);return;}
        if(category_==0 && row_==0) cycleAppearance(action==Action::Left?-1:1);
        else if(category_==0 && row_==1 && reducedMotion()!=(action==Action::Right)) activate(1);
        else if(category_==0 && row_==2) emit quickAdjustment(1,action);
        else if(category_==0 && (row_==3 || row_==4)) adjustDisplay(row_,action==Action::Left?-1:1);
        else if(category_==1 && row_==0) emit quickAdjustment(0,action);
        else if(category_==1 && row_==1) adjustDisplay(1,action==Action::Left?-1:1);
        else if(category_==2 && row_==0 && videoPreviews()!=(action==Action::Right)) activate(3);
        else if(category_==9 && readOnlySaves()!=(action==Action::Right)) activateRow(0);
        else if(category_==15 && row_==2 && crates_) crates_->setAutomaticUpdates(action==Action::Right);

    }
    emit changed();
}
}
