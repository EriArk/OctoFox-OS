#pragma once
#include "core/navigation/ShellController.h"
#include <QQuickWindow>
#include <QQuickItem>
#include <QTimer>
#include <QImage>
#include <QFile>
#include <QSysInfo>
#include <QJsonDocument>
#include <QJsonArray>
#include <QTest>
#include <QTemporaryDir>
#include <QIcon>
#include <QUuid>
#include "../fixtures/HomeSocialFixture.h"
#include "../fixtures/BazaarFixture.h"
#include <memory>
#include "ChatsSmokeScenario.h"
#include "../fixtures/crates/CatalogueFixture.h"

inline void startOnlineSmoke(QQuickWindow* window,trainer::ShellController& shell,const QString& directory,
    bool& completed,int& warnings,QStringList& diagnostics) {
    if(qEnvironmentVariableIsSet("TRAINEROS_CHATS_SMOKE")){startChatsSmoke(window,shell,directory,completed,warnings,diagnostics);return;}
    using trainer::Action;
    const bool collectionOnly=qEnvironmentVariableIsSet("TRAINEROS_PROFILE_COLLECTION_SMOKE");
    const bool pointerOnly=qEnvironmentVariableIsSet("TRAINEROS_POINTER_SMOKE");
    const bool shortcuts=qEnvironmentVariableIsSet("TRAINEROS_SHORTCUT_SMOKE");
    const bool systemOnly=shortcuts || pointerOnly || qEnvironmentVariableIsSet("TRAINEROS_SYSTEM_PANELS_SMOKE");
    const auto appState=systemOnly?std::make_shared<QTemporaryDir>():nullptr;
    auto step=std::make_shared<int>(shortcuts?380:qEnvironmentVariableIsSet("TRAINEROS_DESKTOP_ONLINE_SMOKE")?350:pointerOnly?280:systemOnly?240:qEnvironmentVariableIsSet("TRAINEROS_JOURNAL_SMOKE")?100:collectionOnly?37:0);auto timer=new QTimer(window);timer->setInterval(systemOnly?1250:700);
    auto grantSupport=std::make_shared<std::function<void()>>();
    auto pauseInventory=std::make_shared<bool>(false);
    auto heldInventory=std::make_shared<trainer::BackendAccount::Reply>();
    auto replayPrizes=std::make_shared<std::function<void()>>();
    auto originalHair=std::make_shared<QString>();
    auto prizeWait=std::make_shared<int>(0);
    QObject::connect(timer,&QTimer::timeout,window,[=,&shell,&completed,&warnings,&diagnostics] {
        auto check=[&](bool ok,const QString& why){if(!ok)diagnostics.append(why);};
        auto capture=[&](const QString& name){if(!directory.isEmpty())check(window->grabWindow().save(directory+"/"+name+".png"),"Capture "+name);};
        const auto find=[&](const QString& name) {
            std::function<QQuickItem*(QQuickItem*)> walk=[&](QQuickItem* node)->QQuickItem* {
                if(!node->isVisible())return nullptr;
                if(node->objectName()==name)return node;
                for(auto* child:node->childItems())if(auto* match=walk(child))return match;
                return nullptr;
            };
            return walk(window->contentItem());
        };
        const auto click=[&](const QString& name,Qt::MouseButton button=Qt::RightButton) {
            auto* item=find(name);
            check(item && item->isEnabled(),"Pointer target "+name);
            if(item)QTest::mouseClick(window,button,{},item->mapToScene(item->boundingRect().center()).toPoint());
        };
        const auto panel=[&](const QString& name) {
            auto* card=find("pointer-context-panel");
            check(card,"Context card "+name);
            if(card)check(QRectF(0,0,window->width(),window->height()).contains(card->mapRectToScene(card->boundingRect())),"Bounds "+name);
            capture("context-"+name);
        };
        const auto checkGallery=[&](int count) {
            const auto* grid=find("desktop-crate-gallery");
            check(grid && grid->property("count").toInt()==count,"Rendered catalogue count "+QString::number(count));
        };
        const auto drag=[&](QString from,QString to) {
            auto* start=find(from);auto* end=find(to);
            check(start && end,"Drag targets "+from+" / "+to);
            if (!start || !end) return;
            const auto a=start->mapToScene(start->boundingRect().center()).toPoint();
            const auto b=end->mapToScene(end->boundingRect().center()).toPoint();
            QTest::mousePress(window,Qt::LeftButton,{},a);
            for(int i=1;i<=12;++i) QTest::mouseMove(window,a+(b-a)*i/12,15);
            QTest::mouseRelease(window,Qt::LeftButton,{},b);
        };
        switch((*step)++) {
        case 380:
            window->resize(1440,850);
            shell.openAppsFace("apps");
            shell.collectionManager()->configure(appState->path(),"shortcut-preview");
            *step=245;break;
        case 381: {
            capture("apps-categories");
            auto* apps=shell.apps();
            const auto id=apps->rows().first().toMap()["id"].toString();
            const auto quick=apps->rail();
            const bool pinned=shell.dashboard()->hasAppShortcut(id);
            for (int pass=0;pass<2;++pass) {
                apps->options(0);
                const auto actions=apps->menu();
                for(int i=0;i<actions.size();++i)
                    if(actions[i].toMap()["action"]=="home-pin")apps->menuAction(i);
                check(shell.dashboard()->hasAppShortcut(id)==(pass?pinned:!pinned) && apps->rail()==quick,"Independent Home pin");
            }
            *step=466;break;
        }
        case 466:
            *step=382;
            drag("app-cell-0","app-cell-1");break;
        case 382:
            check(shell.keyboard()->isOpen(),"Grouping prompts without launch");
            shell.keyboard()->insertText("Everyday");shell.keyboard()->pressKey(Qt::Key_Return);break;
        case 383:
            check(shell.apps()->rows().first().toMap()["name"]=="Everyday","Application folder saved");
            capture("apps-folder");
            click("desktop-app-search",Qt::LeftButton);break;
        case 384:
            shell.keyboard()->insertText("music");shell.keyboard()->pressKey(Qt::Key_Return);break;
        case 385:
            check(shell.apps()->rows().size()==1 && shell.apps()->rows().first().toMap()["name"]=="Music","Search by name");
            capture("apps-search");shell.goToSection("games");break;
        case 386:
            shell.openGamesRootItem("library","_all");shell.multiverse()->setViewStyle("grid");break;
        case 387: {
            capture("games-grid");
            const auto id=shell.multiverse()->detail()["id"];
            shell.dispatch(Action::Up);
            check(find("desktop-game-tool-focus"),"Gamepad reaches library tools");
            shell.dispatch(Action::Left);
            shell.dispatch(Action::Right);
            shell.dispatch(Action::Confirm);
            shell.dispatch(Action::Right);
            shell.dispatch(Action::Confirm);
            shell.dispatch(Action::Down);
            check(!find("desktop-game-tool-focus") && shell.dashboard()->libraryPreferences()["order"]=="reverse","Saved gamepad sort");
            click("desktop-library-fold",Qt::LeftButton);
            check(shell.multiverse()->desktopOrder()=="reverse" && shell.multiverse()->detail()["id"]==id,"Sort keeps focused game");
            *step=450;break;
        }
        case 450:
            check(find("desktop-library-fold") && shell.multiverse()->gridColumns()<7,"Larger desktop grid");
            capture("games-folded");
            click("desktop-library-fold",Qt::LeftButton);
            for(int i=0;i<2;++i)click("desktop-grid-size",Qt::LeftButton);
            for(int i=0;i<3;++i)click("desktop-library-sort",Qt::LeftButton);
            break;
        case 451:
            *step=388;drag("grid-game-0","grid-game-2");break;
        case 388:
            check(shell.keyboard()->isOpen(),"A pair of games prompts for a collection name");
            shell.keyboard()->insertText("Weekend");shell.keyboard()->pressKey(Qt::Key_Return);break;
        case 389:
            check(shell.collectionManager()->definitions().isEmpty(),"Typing a name does not commit");
            capture("games-confirm");shell.dispatch(Action::Confirm);break;
        case 390: {
            const auto groups=shell.collectionManager()->definitions();
            check(groups.size()==1,"Confirmed one collection");
            if(groups.isEmpty()) {*step=999;break;}
            drag("grid-game-3","library-collection-"+groups.first().toObject()["id"].toString());break;
        }
        case 391:
            check(shell.collectionManager()->definitions().first().toObject()["games"].toArray().size()==3,"Drop onto manual collection");
            if (const auto* row=find("library-collection-"+shell.collectionManager()->definitions().first().toObject()["id"].toString()))
                check(row->property("count").toInt()==3,"Rail reflects all three registered games");
            else check(false,"Collection still visible after drop");
            capture("games-collected");shell.multiverse()->setViewStyle("list");break;
        case 392:
            capture("games-list");check(find("list-favorite-0"),"List favorite available");
            drag("library-list-row-0","library-list-row-1");break;
        case 393:
            check(shell.keyboard()->isOpen(),"List drag");
            shell.keyboard()->cancel();shell.collectionManager()->close();
            shell.multiverse()->setViewStyle("shelves");break;
        case 394:
            drag("shelf-game-0","shelf-game-1");break;
        case 395:
            check(shell.keyboard()->isOpen(),"Shelf drag");
            shell.keyboard()->cancel();shell.collectionManager()->close();
            shell.multiverse()->setViewStyle("wheel");break;
        case 396:
            drag("multiverse-game-0","multiverse-game-1");break;
        case 397:
            check(shell.keyboard()->isOpen(),"Wheel drag");
            shell.keyboard()->cancel();shell.collectionManager()->close();
            check(shell.collectionManager()->definitions().size()==1,"Cancelled gestures preserve collections");break;
        case 398:
            shell.openAppsFace("crates");break;
        case 399:
            check(shell.crates()->desktopBrowse() && shell.crates()->focusIndex()==0,"Desktop shelf");
            capture("crates-shelf");
            click("crate-tile-games",Qt::LeftButton);break;
        case 400:
            check(shell.crates()->focusIndex()==2,"In-place switch");
            click("crate-project-1",Qt::LeftButton);break;
        case 401:
            check(shell.crates()->detailOpen(),"Project open");capture("crates-detail");
            click("desktop-crate-image",Qt::LeftButton);break;
        case 402:
            check(shell.crates()->expanded(),"Fullscreen screenshot");capture("crates-gallery");
            shell.dispatch(Action::Back);break;
        case 403:
            check(!shell.crates()->expanded() && shell.crates()->detailOpen(),"Back to details");
            shell.dispatch(Action::Back);break;
        case 404:
            check(shell.crates()->projectIndex()==1 && !shell.crates()->detailOpen(),"Restore grid selection");
            click("desktop-crate-sort",Qt::LeftButton);break;
        case 405:
            check(shell.crates()->sortMode()==1,"Alphabetical projects");
            click("desktop-crate-search",Qt::LeftButton);break;
        case 406:
            check(shell.keyboard()->isOpen(),"Search keyboard");
            shell.keyboard()->insertText("rally");shell.keyboard()->pressKey(Qt::Key_Return);break;
        case 407:
            check(shell.crates()->projectCount()==1 && shell.crates()->project()["id"]=="micro-rally","Filter catalogue");
            checkGallery(1);capture("crates-search");window->resize(1200,675);break;
        case 408:
            click("crate-tile-apps",Qt::LeftButton);break;
        case 409:
            check(shell.crates()->query().isEmpty() && shell.crates()->focusIndex()==3,"Fresh crate");
            checkGallery(shell.crates()->projectCount());capture("crates-small");*step=414;break;
        case 410:
            click("desktop-app-sort",Qt::LeftButton);break;
        case 411:
            check(shell.apps()->appSort()==1,"Reverse apps");
            click("desktop-app-sort",Qt::LeftButton);break;
        case 412:
            drag("app-cell-0","app-cell-2");break;
        case 413:
            check(shell.apps()->appSort()==2 && shell.apps()->rows().at(2).toMap()["name"]=="Calculator"
                && !shell.keyboard()->isOpen(),"Manual order, no folder");
            capture("apps-manual");click("desktop-app-sort",Qt::LeftButton);*step=381;break;
        case 414: {
            const auto dir=appState->path()+"/crate-store";
            QDir().mkpath(dir+"/active");
            for (const auto& id:QStringList{"micro-rally","pocket-golf"}) {
                QFile receipt(dir+"/active/"+id+".json");
                check(receipt.open(QIODevice::WriteOnly),"Isolated Crates receipt");
                receipt.write(QJsonDocument(QJsonObject{{"id",id},{"kind","game"},{"version","1.0"}}).toJson());
            }
            auto* jobs=shell.crates()->installer();
            jobs->configure("/not-executed",{},dir);
            auto arch=QSysInfo::currentCpuArchitecture();
            if (arch=="arm64") arch="aarch64";
            jobs->useCatalogue({QVariantMap{{"id","micro-rally"},{"version","2.0"},{"compatibility","untested"},{"architecture",arch}}},{});
            jobs->setOnline(true);
            break;
        }
        case 415:
            click("desktop-crate-installed",Qt::LeftButton);break;
        case 416:
            check(shell.crates()->projectCount()==2 && shell.crates()->section()=="installed","Installed receipts");
            window->resize(1440,850);break;
        case 417:
            checkGallery(2);capture("crates-installed");
            click("desktop-crate-updates",Qt::LeftButton);break;
        case 418:
            check(shell.crates()->projectCount()==1 && shell.crates()->section()=="updates","Update membership");
            checkGallery(1);click("desktop-crate-all",Qt::LeftButton);break;
        case 419:
            check(shell.crates()->updatePrompt(),"Untested update requires confirmation");
            shell.crates()->confirmUpdates(false);
            check(shell.crates()->installer()->tasks().isEmpty(),"Cancel queued nothing");
            break;
        case 350: {
            window->resize(1440,900);
            auto* social=shell.social();
            trainer::HomeSocialFixture::isolateProvider(*social);
            shell.openOnlineFace("lobby");
            QVariantList rooms, friends, communities;
            QStringList names{"Mika","Ren","Sol","June","Lio","Kit"};
            QStringList titles{"Sunset circuit","Afternoon break","The practice room","Open table","Sunday league","Newcomers"};
            for(int i=0;i<6;++i) {
                const auto id=QString::number(i+2);
                friends.append(QVariantMap{{"id",id},{"name",names[i]},{"type",i==5?3:1},{"presence",i%2?"offline":"online"}});
                communities.append(QVariantMap{{"id",id},{"name",titles[i]},{"kind","community"}});
                rooms.append(QVariantMap{{"lobby",id},{"owner",id},{"title",titles[i]},{"name",names[i]},
                    {"topic",i%2?"party-games":"racing"},{"access",i%3?"public":"approval"},
                    {"seats",4},{"available",i%3+1},{"expires",QDateTime::currentSecsSinceEpoch()+600},
                    {"game",QVariantMap{{"title",i%2?"Pocket Golf":"Micro Rally"},{"platform","Crates"}}}});
            }
            auto chat=trainer::HomeSocialFixture::chat("dm","2","Mika");
            chat["lastInteraction"]=QDateTime::currentMSecsSinceEpoch();
            trainer::HomeSocialFixture::publish(*social,{{"state","connected"},{"userId","1"},{"name","Player"},
                {"voice",QVariantMap{{"channel","dm"},{"state","connected"},{"name","Mika"},{"participants",2},{"speakers",QStringList{"2"}}}},
                {"friends",friends},{"communities",communities},{"lobbyDirectory",QVariantMap{{"rows",rooms}}},
                {"channel","dm"},{"chats",QVariantList{chat}},
                {"messages",QVariantList{
                    QVariantMap{{"id","m1"},{"author","2"},{"name","Mika"},{"timestamp","2026-12-12T15:20:00Z"},{"text","Ready for another round?"}},
                    QVariantMap{{"id","m2"},{"author","1"},{"name","Player"},{"timestamp","2026-12-12T15:21:00Z"},{"text","Sure! Micro Rally or Pocket Golf?"}},
                    QVariantMap{{"id","m3"},{"author","2"},{"name","Mika"},{"timestamp","2026-12-12T15:22:00Z"},{"text","Micro Rally. I’ll invite Ren too."}}}}});
            QTest::mouseMove(window,{10,10});
            break;
        }
        case 351:
            if (auto* card=find("lobby-card-1"))
                QTest::mouseMove(window,card->mapToScene(card->boundingRect().center()).toPoint());
            break;
        case 352:
            check(find("desktop-room-preview") && shell.social()->lobbyFocus()==2 && shell.social()->menu().isEmpty(),"Preview without joining");
            capture("desktop-lobby");click("lobby-create",Qt::LeftButton);break;
        case 353: {
            auto* social=shell.social();
            check(social->lobbyCreateOpen(),"Create from catalogue");click("desktop-room-name",Qt::LeftButton);
            *step=467;break;
        }
        case 467: {
            check(window->activeFocusItem()==find("desktop-room-name"),"Room field takes focus");
            QTest::keyClick(window,Qt::Key_A,Qt::ControlModifier);
            for(auto key:{Qt::Key_L,Qt::Key_A,Qt::Key_P})QTest::keyClick(window,key);
            break;
        }
        case 468: {
            auto* social=shell.social();
            *step=354;
            check(social->lobbyDraft()["title"].toString().toLower()=="lap" && !shell.keyboard()->isOpen(),"Type into room name");
            capture("desktop-create");
            social->setLobbyGames({QVariantMap{{"key","race"},{"id","race"},{"title","Micro Rally"},{"platform","crates"},{"mode","netplay"},{"seats",4}},
                QVariantMap{{"key","golf"},{"id","golf"},{"title","Pocket Golf"},{"platform","crates"},{"mode","netplay"},{"seats",2}}});
            social->openLobbyPicker();break;
        }
        case 354:
            check(find("lobby-picker-games"),"Desktop picker");
            click("lobby-picker-mode-0",Qt::LeftButton);break;
        case 355:
            check(shell.social()->lobbyPicker()["choices"].toList().size()==1,"Mode added to proposal strip");
            capture("desktop-picker");
            click("remove-proposal-"+shell.social()->lobbyPicker()["choices"].toList().value(0).toMap()["key"].toString(),Qt::LeftButton);
            check(shell.social()->lobbyPicker()["choices"].toList().isEmpty(),"Remove one proposal");
            shell.social()->lobbyPickerAction("cancel");shell.social()->cancelLobbyDraft();
            shell.openOnlineFace("bazaar");
            trainer::BazaarFixture::populate(*shell.bazaar());
            break;
        case 356:
            capture("desktop-bazaar");
            check(shell.bazaar()->property("galleryColumns").toInt()>=2,"Bazaar gallery");
            shell.bazaar()->focus("room:11");*step=460;break;
        case 460: {
            const auto *banner=find("bazaar-official"), *view=find("bazaar-player-grid");
            check(banner && view && banner->mapToScene({0,banner->height()}).y()<=view->mapToScene({0,0}).y(),"Banner scrolls out with rooms");
            capture("bazaar-scrolled");shell.bazaar()->focus("official");break;
        }
        case 461:
            if(auto* banner=find("bazaar-official"))check(banner->mapToScene({0,0}).y()>0,"Controller returns to banner");
            shell.openOnlineFace("chats");shell.selectChatFace("chats");
            shell.social()->setGameActivity("2",{{"joinable",true},{"game",QVariantMap{{"label","Micro Rally"}}}});
            *step=357;break;
        case 357:
            check(find("received-0") && find("sent-1") && find("active-call-bar"),"Both message directions and live voice strip");
            capture("desktop-messages");click("conversation-details",Qt::LeftButton);*step=462;break;
        case 462:
            check(find("conversation-member-2") && find("message-day-0"),"Friend details and local date");
            capture("contact-details");click("conversation-side-close",Qt::LeftButton);
            check(!find("conversation-side"),"Close details");
            shell.selectChatFace("contacts");*step=358;break;
        case 358:
            check(find("desktop-social-gallery"),"Friends gallery");
            capture("desktop-friends");
            click("friend-invite-2",Qt::LeftButton);
            check(shell.social()->lobbyCreateOpen(),"Invite starts a draft without sending");
            shell.social()->cancelLobbyDraft();
            shell.dispatch(Action::Down);shell.dispatch(Action::Right);break;
        case 359:
            check(shell.social()->galleryCanMoveLeft(),"Horizontal navigation in gallery");
            shell.dispatch(Action::Left);check(!shell.chatNavigationFocused(),"Move within gallery before leaving it");
            shell.selectChatFace("communities");break;
        case 360:
            capture("desktop-communities");click("desktop-conversation-search",Qt::LeftButton);
            shell.keyboard()->insertText("Sunset");shell.keyboard()->pressKey(Qt::Key_Return);
            check(shell.social()->rows().size()==1,"Filter joined communities");
            shell.social()->clearPeopleFilter();window->resize(960,540);break;
        case 361:
            check(!find("desktop-social-gallery") && find("social-people") && shell.social()->property("galleryColumns")==1,
                  "Compact layout restores the original list");
            capture("compact-communities");window->resize(1280,720);
            shell.openOnlineFace("lobby");shell.social()->createAnotherLobby();shell.social()->submitLobbyDraft();break;
        case 362:
            check(find("lobby-back-to-catalogue"),"Joined room opens");
            capture("desktop-room");click("lobby-back-to-catalogue",Qt::LeftButton);break;
        case 363:
            check(find("lobby-catalogue") && !shell.social()->myLobbies().isEmpty(),"Browse without leaving the room");
            capture("desktop-lobby-720");shell.openOnlineFace("chats");shell.selectChatFace("groups");
            trainer::HomeSocialFixture::publish(*shell.social(),{{"state","connected"},{"userId","1"},{"channel","group"},
                {"chats",QVariantList{QVariantMap{{"id","group"},{"kind","groups"},{"name","Weekend crew"},
                    {"members",QVariantList{QVariantMap{{"id","2"},{"username","Mika"}},QVariantMap{{"id","3"},{"username","Ren"}}}}}}},
                {"messages",QVariantList{QVariantMap{{"id","m2"},{"author","2"},{"name","Mika"},{"text","One more race?"}}}}});
            break;
        case 364: {
            check(find("desktop-chat-play"),"Group conversation offers existing Together flow");
            capture("desktop-groups");click("conversation-details",Qt::LeftButton);*step=463;break;
        }
        case 463: {
            check(find("conversation-member-2") && find("conversation-member-3"),"Group roster");
            capture("group-details");shell.selectChatFace("friends");
            auto* social=shell.social();
            social->setSearchKind("people");
            *step=469;break;
        }
        case 469: {
            click("desktop-discover-search",Qt::LeftButton);break;
        }
        case 470: {
            check(window->activeFocusItem()==find("desktop-discover-search"),"Search takes focus");
            for(auto key:{Qt::Key_M,Qt::Key_I,Qt::Key_Return})QTest::keyClick(window,key);
            break;
        }
        case 471: {
            auto* social=shell.social();
            *step=365;
            check(social->query().toLower()=="mi" && !shell.keyboard()->isOpen(),"Type directly into Discover");
            QVariantList people;
            for (const auto& name : QStringList{"Mika","Mio","Mila","Mira","Miko","Minnie"})
                people.append(QVariantMap{{"id",name},{"name",name},{"kind","person"},{"tag","@"+name.toLower()}});
            trainer::HomeSocialFixture::publish(*social,{{"state","connected"},{"userId","1"},{"searchResults",people}});
            break;
        }
        case 365:
            check(shell.social()->property("galleryColumns")==2 && !shell.social()->query().isEmpty(),"Desktop people search");
            capture("desktop-search");
            shell.social()->setOwner("desktop-guest");
            shell.openOnlineFace("bazaar");*step=464;break;
        case 464: {
            check(find("bazaar-official"),"Guest sign-in keeps Bazaar preview");
            capture("bazaar-guest");
            bool requested=false;
            const auto listener=QObject::connect(shell.social(),&trainer::SocialController::commandRequested,window,
                [&](const QString& action){if(action=="login")requested=true;});
            click("bazaar-sign-in",Qt::LeftButton);
            QObject::disconnect(listener);
            check(requested,"Sign in requests Fluxer on isolated provider");
            *step=366;break;
        }
        case 0: window->resize(1280,720);shell.goToPage(0);shell.openOnlineFace("lobby");break;
        case 1:
            check(shell.primaryId()=="online" && shell.socialActive(),"Lobby entry");
            capture("online-lobby-wide");shell.dispatch(Action::NextFace);break;
        case 2:
            check(shell.onlineFace()=="bazaar" && !shell.socialActive(),"Bazaar independent of conversation");
            capture("online-bazaar-wide");shell.openAppsFace("crates");break;
        case 3:
            check(shell.primaryId()=="apps" && shell.appsFace()=="crates" && !shell.socialActive(),"Crates entry");
            capture("apps-crates-wide");shell.openOnlineFace("chats");break;
        case 4:
            check(shell.onlineFace()=="chats" && shell.socialActive(),"Chats entry");
            capture("online-chats-wide");
            shell.dispatch(Action::Back);
            check(shell.chatNavigationFocused() && shell.socialFace()=="chats","Back enters the chat rail");
            shell.dispatch(Action::Down);
            check(shell.chatNavigationFocused() && shell.socialFace()=="groups","Groups follows Messages");
            shell.dispatch(Action::Down);break;
        case 5:
            check(shell.socialFace()=="communities" && shell.chatNavigationFocused(),"Controller chat sections");
            capture("online-communities-wide");shell.dispatch(Action::Right);
            check(!shell.chatNavigationFocused() && shell.socialFace()=="communities","Right enters the selected section");
            shell.openProfile();break;
        case 6:
            check(shell.service()=="profile","Profile overlay");capture("online-profile-return");
            shell.dispatch(Action::Back);window->resize(960,540);break;
        case 7:
            check(shell.onlineFace()=="chats" && shell.socialFace()=="communities" && !shell.serviceOpen(),"Profile returns to chats");
            shell.dispatch(Action::Back);check(shell.chatNavigationFocused(),"Compact Back reaches sections");
            capture("online-chats-compact");shell.openAppsFace("crates");break;
        case 8:
            capture("apps-crates-compact");shell.openAppsFace("apps");break;
        case 9:
            check(shell.faceNames()==QStringList({"Apps","Crates","Browser","Files"}),"Apps faces");
            capture("apps-compact");shell.openGameHubFace("spaces");break;
        case 10: {
            QStringList screens;
            for(const auto& entry:shell.adapterMenu()) {
                const auto screen=entry.toMap();
                const auto id=screen["id"].toString();
                check(!id.isEmpty() && id!="lobby","Lobby stays in Online");
                screens.append(screen["label"].toString());
            }
            check(shell.adapterActive() && !screens.isEmpty() && shell.faceNames()==screens,"GameHub shows the adapter's screens in order");
            capture("gamehub-compact");
            // The adapter's Trainer Card uses the local ID "profile".
            shell.selectAdapterScreen("profile");
            check(shell.adapterActive() && shell.adapterScreen()=="profile" && !shell.serviceOpen(),
                  "Trainer Card stays inside the game module");
            window->resize(1280,720);shell.openOnlineFace("chats");break;
        }
        case 11: {
            trainer::HomeSocialFixture::isolateProvider(*shell.social());
            trainer::HomeSocialFixture::publish(*shell.social(),{{"state","connected"},{"userId","self"},{"name","Player"},{"channel","dm"},
                {"chats",QVariantList{trainer::HomeSocialFixture::chat("dm","friend","A friend")}},
                {"messages",QVariantList{QVariantMap{{"id","m1"},{"author","friend"},{"name","A friend"},{"timestamp","2026-12-12T15:20:00Z"},{"text","Ready for another round?"}}}}});
            *step=472;break;
        }
        case 472:
            click("online-chat-chats",Qt::LeftButton);
            *step=12;break;
        case 12:
            check(shell.socialFace()=="chats","Touch did not select Messages");
            check(shell.social()->account()["state"]=="connected","Connected fixture was replaced");
            capture("online-connected-wide");shell.dispatch(Action::Back);
            check(shell.chatNavigationFocused(),"Connected Back reaches sections");window->resize(960,540);break;
        case 13:
            capture("online-connected-compact");shell.goToPage(0);break;
        case 14: {
            auto* account=shell.backendAccount();
            const QString player="11111111-1111-4111-8111-111111111111";
            const auto date=QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
            auto store=std::make_shared<QJsonObject>(QJsonObject{{"player_id",player},{"revision","31"},{"items",QJsonArray{}},{"equipped",QJsonValue()}});
            QJsonArray offers;
            for(const auto name:{"aurora","dusk","orbit"})offers.append(QJsonObject{{"id","profile."+QString(name)},{"appearance",name},{"title",QString(name).left(1).toUpper()+QString(name).mid(1)},
                {"description","A permanent illustrated world for your character."},{"price",250},{"minimum_level",1},{"revision","1"},{"kind","permanent_license"},{"available",true}});
            // Scenery is acquired through Bazaar. The profile only applies owned scenes.
            QJsonArray scenes;
            for(const auto& offer:offers){
                auto scene=offer.toObject();
                scene["purchase_id"]=QUuid::createUuid().toString(QUuid::WithoutBraces);
                scenes.append(scene);
            }
            (*store)["catalogue"]=offers;
            (*store)["items"]=scenes;
            (*store)["outfit_catalogue"]=QJsonArray{QJsonObject{{"id","outfit.slot.1"},{"slot_number",1},
                {"purpose","outfit_slot"},{"title","Look slot 1"},{"revision","1"},{"price",250},{"kind","permanent_license"}}};
            auto balance=std::make_shared<int>(1000);
            auto supported=std::make_shared<bool>(false);
            *grantSupport=[store,balance,supported]{*supported=true;*balance+=2000;(*store)["revision"]="40";};
            account->setServices({[player,date,store,balance,supported](QByteArray,QString path,QJsonObject body,QByteArray,trainer::BackendAccount::Reply done){
                if(path=="/v1/auth/refresh")done(200,{{"player_id",player},{"session_id","33333333-3333-4333-8333-333333333333"},{"fluxer_subject","12345"},
                    {"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},{"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}});
                else if(path=="/v1/me/support")done(200,{{"provider","patreon"},{"available",true},{"state",*supported?"connected":"unlinked"},{"multiplier",*supported?3:1}});
                else if(path=="/v1/me/progression")done(200,{{"player_id",player},{"balance",*balance},{"revision",(*store)["revision"]},{"checked_at",date},
                    {"support",QJsonObject{{"multiplier",*supported?3:1},{"verified_until",QDateTime::currentDateTimeUtc().addDays(1).toString(Qt::ISODateWithMs)}}},
                    {"support_preview",QJsonObject{{"policy","support-preview-2026-10-v1"},{"state","calculation_only"},{"activation_available",false},
                        {"eligible_rewards",31},{"base_sparks",1000},{"credited_reward_sparks",*supported?3000:1000},{"options",QJsonArray{
                            QJsonObject{{"id","support-x2"},{"title","Support x2"},{"multiplier",2},{"top_up",*supported?0:1000},{"potential_balance",*balance+(*supported?0:1000)}},
                            QJsonObject{{"id","support-x3"},{"title","Support x3"},{"multiplier",3},{"top_up",*supported?0:2000},{"potential_balance",*balance+(*supported?0:2000)}}}}}},
                    {"mastery",QJsonObject{{"xp",2000},{"level",5},{"level_xp",200},{"next_level_xp",700}}},
                    {"challenge",QJsonObject{{"challenge","TrainerOS-example-link-code"},{"username","Example"}}},
                    {"history",QJsonArray{QJsonObject{{"id","44444444-4444-4444-8444-444444444444"},{"source",*supported?"support.topup":"ra.completion"},
                        {"title","Example completed set"},{"xp",*supported?0:1100},{"sparks",*supported?1100:550},{"support_multiplier",3},{"earned_at",date}}}}});
                else if(path=="/v1/me/inventory")done(200,*store);
                else if(path=="/v1/me/purchases") {
                    auto slot=(*store)["outfit_catalogue"].toArray().first().toObject();
                    if(body["offer_id"]!=slot["id"] || body["expected_price"]!=slot["price"] || body["offer_revision"].toInt()!=1
                        || !(*store)["outfit_items"].toArray().isEmpty()){done(409,{{"code","offer_changed"}});return;}
                    slot["purchase_id"]="55555555-5555-4555-8555-555555555555";
                    (*store)["outfit_items"]=QJsonArray{slot};
                    auto receipt=body;receipt["id"]="55555555-5555-4555-8555-555555555555";receipt["player_id"]=player;receipt["price"]=receipt.take("expected_price");
                    (*store)["receipt"]=receipt;(*store)["revision"]="33";*balance-=slot["price"].toInt();done(200,*store);
                } else if(path=="/v1/me/inventory/appearance") {(*store)["equipped"]=body["offer_id"];(*store)["revision"]=QString::number((*store)["revision"].toString().toInt()+1);done(200,*store);}
                else done(503,{});
            },[](QString,auto done){done(true,QJsonDocument(QJsonObject{{"refresh_token",QString(43,'r')}}).toJson());},[](QString,QByteArray,auto done){done(true);},[](QUrl){return false;},[](QString){return QByteArray();},[](QString,QByteArray){return true;}});
            account->configure("ui-progression-fixture");shell.openProfile();window->resize(1280,720);break;
        }
        case 15:
            check(shell.profileAccount()["levelText"]=="5" && shell.profileAccount()["sparksText"]=="1000","Profile projects verified server data");
            capture("progression-profile-wide");shell.activate(4,"profile");break;
        case 16:
            capture("progression-account-wide");shell.dispatch(Action::Down);shell.dispatch(Action::Down);shell.dispatch(Action::Down);
            check(shell.profileFocus()==3,"Reward controller actions");window->resize(960,540);break;
        case 17:
            capture("progression-account-compact");shell.dispatch(Action::Back);break;
        case 18:
            capture("progression-profile-compact");shell.dispatch(Action::Back);break;
        case 19:
            shell.openProfile();shell.activate(9,"profile");shell.backendAccount()->selectShopItem(1);window->resize(1280,720);break;
        case 20:
            check(shell.profileRoute()=="shop","Appearance route");
            shell.dispatch(Action::Left);shell.dispatch(Action::Confirm);
            check(shell.backendAccount()->shop()["review"].toMap().isEmpty(),"Controller Refresh does not buy");
            shell.dispatch(Action::Right);capture("shop-aurora-wide");shell.dispatch(Action::Down);break;
        case 21:
            check(shell.backendAccount()->shop()["selected"].toMap()["id"]=="profile.dusk","Choose owned scenery");
            capture("shop-dusk-wide");window->resize(960,540);shell.dispatch(Action::Down);break;
        case 22:
            check(shell.backendAccount()->shop()["selected"].toMap()["id"]=="profile.orbit","Controller selects Orbit");
            capture("shop-orbit-compact");shell.dispatch(Action::Confirm);break;
        case 23:
            check(shell.backendAccount()->profileAppearance()=="orbit" && shell.profileAccount()["sparksText"]=="1000"
                  && shell.backendAccount()->shop()["review"].toMap().isEmpty(),"Applying owned scenery is free");
            capture("shop-applied-compact");shell.dispatch(Action::Back);
            shell.activate(1,"profile");shell.outfits()->select(1);break;
        case 24: {
            const auto review=shell.backendAccount()->outfits()["review"].toMap();
            check(shell.profileRoute()=="outfits" && review["id"]=="outfit.slot.1" && review["price"]==250,"Explicit slot purchase review");
            capture("slot-confirm-compact");shell.dispatch(Action::Back);
            check(shell.backendAccount()->outfits()["review"].toMap().isEmpty() && shell.profileAccount()["sparksText"]=="1000"
                  && shell.backendAccount()->outfits()["items"].toList().isEmpty(),"Cancel leaves balance and slots intact");
            window->resize(1280,720);shell.dispatch(Action::Right);break;
        }
        case 25:
            check(shell.backendAccount()->outfits()["review"].toMap()["id"]=="outfit.slot.1","Controller reopens slot review");
            capture("slot-confirm-wide");shell.dispatch(Action::Right);shell.dispatch(Action::Confirm);break;
        case 26: {
            const auto slotsOwned=shell.backendAccount()->outfits()["items"].toList();
            check(shell.profileAccount()["sparksText"]=="750","Purchase updates real projection");
            check(slotsOwned.size()==1 && slotsOwned.first().toMap()["id"]=="outfit.slot.1","Purchase delivers one slot");
            check(shell.backendAccount()->profileAppearance()=="orbit","Slot purchase preserves applied scenery");
            shell.dispatch(Action::Back);shell.dispatch(Action::Back);break;
        }
        case 27:
            shell.openProfile();shell.activate(10,"profile");window->resize(1280,720);break;
        case 28:
            check(shell.profileRoute()=="support" && shell.profileAccount()["previewKnown"].toBool(),"Server support preview route");
            check(shell.backendAccount()->progression()["support_preview"].toMap()["options"].toList()[1].toMap()["potential_balance"].toInt()==2750,"Support preview includes spent rewards");
            capture("support-wide");shell.backendAccount()->refreshSupport();window->resize(960,540);break;
        case 29:
            check(shell.profileAccount()["signedIn"].toBool() && shell.profileAccount()["previewKnown"].toBool(),"Support Refresh preserves login and calculation");
            capture("support-compact");shell.dispatch(Action::Back);
            check(shell.profileRoute()=="summary" && shell.profileFocus()==10,"Support returns to its entry");shell.dispatch(Action::Back);break;
        case 30:
            (*grantSupport)();shell.backendAccount()->refreshProgression(false);shell.openProfile();shell.activate(10,"profile");window->resize(1280,720);break;
        case 31:
            check(shell.profileAccount()["sparksText"]=="2750" && shell.profileAccount()["xp"].toInt()==2000,"Support credit does not multiply XP");
            check(shell.backendAccount()->progression()["support_preview"].toMap()["options"].toList()[1].toMap()["top_up"].toInt()==0,"Granted support is removed from remaining top-up");
            capture("support-granted-wide");shell.dispatch(Action::Back);shell.activate(4,"profile");window->resize(960,540);break;
        case 32:
            capture("support-history-compact");shell.dispatch(Action::Back);shell.dispatch(Action::Back);break;
        case 33: break;
        case 34: {
            auto* account=shell.backendAccount();
            account->setServices({[](QByteArray,QString,QJsonObject,QByteArray,trainer::BackendAccount::Reply done){done(503,{});},
                [](QString,auto done){done(true,{});},[](QString,QByteArray,auto done){done(true);},[](QUrl){return false;},
                [](QString){return QByteArray();},[](QString,QByteArray){return true;}});
            account->configure("ui-support-signed-out");shell.openProfile();
            for(int i=0;i<20 && shell.profileFocus()!=10;++i)shell.dispatch(Action::Down);break;
        }
        case 35: {
            auto* entry=find("profile-support");
            check(shell.profileFocus()==10 && entry && window->contentItem()->boundingRect().contains(
                entry->mapRectToScene(entry->boundingRect())),"Focused Support button is inside the window");
            capture("support-entry-compact");
            click("profile-support",Qt::LeftButton);break;
        }
        case 36:
            check(shell.profileRoute()=="support","Pointer opens Support from the profile");
            check(!shell.profileAccount()["signedIn"].toBool() && !shell.profileAccount()["previewKnown"].toBool()
                  && !shell.profileAccount()["balanceKnown"].toBool(),"Signed-out profile has no balance or projected rewards");
            capture("support-unavailable-compact");shell.dispatch(Action::Back);shell.dispatch(Action::Confirm);
            check(shell.profileRoute()=="support","Controller reopens focused support entry");
            shell.dispatch(Action::Back);shell.dispatch(Action::Back);break;
        case 37: {
            if(shell.trainer()->avatarDescriptor().isEmpty()){--*step;break;}
            const QString player="11111111-1111-4111-8111-111111111111";
            auto store=std::make_shared<QJsonObject>(QJsonObject{{"player_id",player},{"revision","1"},{"items",QJsonArray{}},{"catalogue",QJsonArray{}},{"equipped",QJsonValue()}});
            *originalHair=shell.trainer()->avatarDescriptor()["appearance"].toObject()["hair"].toString();
            QJsonArray offers,items,looks;
            for(int i=1;i<=3;++i){
                QJsonObject slot{{"id","outfit.slot."+QString::number(i)},{"slot_number",i},{"purpose","outfit_slot"},{"title","Look slot "+QString::number(i)},
                    {"revision","1"},{"price",100},{"kind","permanent_license"}};
                offers.append(slot);if(i==3)continue;
                slot["purchase_id"]=QUuid::createUuid().toString(QUuid::WithoutBraces);items.append(slot);
                auto recipe=shell.trainer()->avatarDescriptor()["recipe"].toObject();auto a=recipe["appearance"].toObject();
                a["hair"]=i==1?"bob":"crop";a["shirtColor"]=i==1?"#aabddd":"#a8c9bc";a["shortsColor"]=i==1?"#536274":"#b98e7c";recipe["appearance"]=a;
                looks.append(QJsonObject{{"player_id",player},{"offer_id",slot["id"]},{"name",i==1?"Evening arcade":"Weekend games"},{"recipe",recipe},{"revision","1"}});
            }
            (*store)["outfit_catalogue"]=offers;(*store)["outfit_items"]=items;(*store)["outfits"]=looks;
            shell.backendAccount()->setServices({[store,player,pauseInventory,heldInventory](QByteArray,QString path,QJsonObject body,QByteArray,trainer::BackendAccount::Reply done){
                if(path=="/v1/auth/refresh")done(200,{{"player_id",player},{"session_id","33333333-3333-4333-8333-333333333333"},{"fluxer_subject","12345"},
                    {"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},{"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}});
                else if(path=="/v1/me/inventory"){if(*pauseInventory)*heldInventory=done;else done(200,*store);}
                else if(path.startsWith("/v1/me/inventory/outfits/")){
                    auto values=(*store)["outfits"].toArray();for(int i=0;i<values.size();++i){auto row=values[i].toObject();if(row["offer_id"]==path.section('/',-1)){row["name"]=body["name"];row["recipe"]=body["recipe"];row["revision"]="2";values[i]=row;}}
                    (*store)["outfits"]=values;(*store)["revision"]="2";done(200,*store);
                }else done(503,{});
            },[](QString,auto done){done(true,QJsonDocument(QJsonObject{{"refresh_token",QString(43,'r')}}).toJson());},[](QString,QByteArray,auto done){done(true);},[](QUrl){return false;},[](QString){return QByteArray();},[](QString,QByteArray){return true;}});
            shell.backendAccount()->configure("ui-outfits-fixture");shell.openProfile();shell.activate(1,"profile");shell.outfits()->select(1);window->resize(1280,720);break;
        }
        case 38:
            if(shell.outfits()->view()["previewBusy"].toBool()){--*step;break;}
            if((*prizeWait)++<2){--*step;break;}
            check(shell.profileRoute()=="outfits","Wardrobe opens saved looks");
            check(shell.outfits()->view()["rows"].toList().size()==4,"Owned slots plus one purchase entry");capture("outfits-wide");
            *pauseInventory=true;shell.backendAccount()->refreshShop();
            check(shell.backendAccount()->outfits()["busy"].toBool()&&!shell.outfits()->view()["busy"].toBool(),"Slow inventory refresh does not block cached looks");
            shell.outfits()->select(1);break;
        case 39:
            if(shell.trainer()->saving()||shell.trainer()->avatarBusy()){--*step;break;}
            check(shell.trainer()->avatarDescriptor()["appearance"].toObject()["hair"]==*originalHair,"Clothes do not change the player's hair");
            check(shell.trainer()->avatarDescriptor()["appearance"].toObject()["shirtColor"]=="#aabddd","Saved set applies the garment colour");
            check(shell.outfits()->view()["wearing"].toBool(),"Saved look is marked as worn");
            if(*heldInventory){(*heldInventory)(503,{});*heldInventory={};}*pauseInventory=false;shell.backendAccount()->refreshShop();
            shell.outfits()->activate(2);shell.keyboard()->cancel();shell.outfits()->acceptName("Arcade night");window->resize(960,540);break;
        case 40:
            check(shell.outfits()->view()["selected"].toMap()["name"]=="Arcade night","Slot rename reaches inventory");capture("outfits-compact");
            shell.outfits()->selectCategory(1);shell.outfits()->selectItem(1);shell.outfits()->equip();break;
        case 41:
            if(shell.trainer()->saving()||shell.trainer()->avatarBusy()){--*step;break;}
            capture("outfits-autosaved");check(shell.trainer()->appearance()["top"]=="polo-short-sleeve","Set edits save without confirmation");
            shell.outfits()->select(3);break;
        case 42:
            capture("outfits-purchase");check(!shell.backendAccount()->shop()["review"].toMap().isEmpty(),"Slot has explicit purchase review");
            shell.dispatch(Action::Back);shell.dispatch(Action::Back);check(shell.profileRoute()=="summary"&&shell.profileFocus()==1,"Wardrobe returns to focused entry");shell.dispatch(Action::Back);break;
        case 43: {
            const QString player="11111111-1111-4111-8111-111111111111";
            const auto now=QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
            QJsonArray rows;
            int sequence=0;
            for(const auto kind:{"beaten","outfit_slot","clothing"}) {
                ++sequence;rows.append(QJsonObject{{"id",QUuid::createUuid().toString(QUuid::WithoutBraces)},{"player_id",player},
                    {"kind",kind},{"title",sequence==1?"A completed adventure":sequence==2?"Level 3 look slot":"Level 3 wardrobe reward"},
                    {"game_id",sequence==1?QJsonValue(7):QJsonValue()},{"level",sequence==1?QJsonValue():QJsonValue(3)},{"earned_at",now},{"sequence",sequence}});
            }
            // Previously collected groups test scrolling without changing the pending ceremony.
            auto earned=rows;
            for(int i=0;i<12;++i){
                auto grant=rows.first().toObject();
                grant["id"]=QUuid::createUuid().toString(QUuid::WithoutBraces);
                grant["sequence"]=++sequence;
                grant["title"]=QStringList{"Micro Rally","Octo Golf","Island survey","Arcade league"}[i%4]+(i>=4?QString(" · Season %1").arg(i/4+1):QString());
                grant["kind"]=QStringList{"completed","hardcore","workshop","beaten"}[i%4];
                grant["game_id"]=i%4==2?QJsonValue():QJsonValue(20+i);
                grant["level"]=i%4==2?QJsonValue(2+i/4*6):QJsonValue();
                earned.append(grant);
            }
            auto prizes=std::make_shared<QJsonObject>(QJsonObject{{"player_id",player},{"revision","50"},{"pending",3},{"items",earned},{"waiting",rows},
                {"shelf",QJsonArray{}},{"upcoming",QJsonArray{QJsonObject{{"level",4},{"slot",false}},QJsonObject{{"level",5},{"slot",false}},QJsonObject{{"level",6},{"slot",true}}}}});
            *replayPrizes=[prizes,rows]{(*prizes)["waiting"]=rows;(*prizes)["pending"]=rows.size();};
            shell.backendAccount()->setServices({[player,prizes](QByteArray,QString path,QJsonObject body,QByteArray,trainer::BackendAccount::Reply done){
                if(path=="/v1/auth/refresh")done(200,{{"player_id",player},{"session_id","33333333-3333-4333-8333-333333333333"},{"fluxer_subject","12345"},
                    {"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},{"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}});
                else if(path.startsWith("/v1/me/prizes")) {
                    if(path.section('?',0,0).endsWith("/seen")){QJsonArray left;for(const auto v:(*prizes)["waiting"].toArray())if(!body["ids"].toArray().contains(v.toObject()["id"]))left.append(v);(*prizes)["pending"]=left.size();(*prizes)["waiting"]=left;}
                    if(path.section('?',0,0).endsWith("/shelf"))(*prizes)["shelf"]=body["games"].toArray().isEmpty()?QJsonArray{}:QJsonArray{QJsonObject{{"game_id",7},{"title","A completed adventure"},{"beaten",true},{"completed",false}}};
                    done(200,*prizes);
                } else done(503,{});
            },[](QString,auto done){done(true,QJsonDocument(QJsonObject{{"refresh_token",QString(43,'r')}}).toJson());},[](QString,QByteArray,auto done){done(true);},[](QUrl){return false;},[](QString){return QByteArray();},[](QString,QByteArray){return true;}});
            shell.backendAccount()->configure("ui-prizes-fixture");shell.openProfile();shell.activate(11,"profile");window->resize(1280,720);break;
        }
        case 44:
            check(shell.profileRoute()=="prizes","Reward collection route");capture("prizes-wide");
            shell.activate(100,"profile");shell.activate(2,"profile");check(shell.backendAccount()->prizes()["shelf"].toList().size()==1,"Trophy added to shelf");
            *step=144;break;
        case 144:
            capture("prizes-displayed");
            check(shell.backendAccount()->prizes()["selected"].toMap()["on_shelf"].toBool(),"Selected game reflects the displayed trophy");
            if(shell.property("desktopPrizeGrid").toBool()){
                shell.dispatch(Action::NextFace);
                shell.dispatch(Action::NextFace);
                check(shell.backendAccount()->prizes()["selected"].toMap()["level"].toInt()==3,"Desktop level filter selects an earned milestone");
                shell.dispatch(Action::PreviousFace);
                check(shell.backendAccount()->prizes()["selected"].toMap()["game_id"].toInt()==7,"Desktop trophy filter selects a verified game");
            }
            shell.activate(1,"profile");*step=45;break;
        case 45:
            check(shell.backendAccount()->prizes()["celebrating"].toBool(),"Explicit grouped celebration");capture("prizes-celebration-wide");
            shell.dispatch(Action::Back);check(shell.backendAccount()->prizes()["pending"].toInt()==3,"Later keeps unpresented grants");
            window->resize(960,540);shell.activate(101,"profile");break;
        case 46:
            capture("prizes-pending-item-compact");shell.activate(1,"profile");break;
        case 47: {
            capture("prizes-celebration-compact");shell.dispatch(Action::Confirm);
            check(shell.backendAccount()->prizes()["pending"].toInt()==2,"Only this game's moment acknowledged");
            check(shell.backendAccount()->prizes()["ceremony"].toMap()["slot"].toBool(),"Level groups clothing with slot");
            *step=147;break;
        }
        case 147: {
            *step=48;
            const std::function<QQuickItem*(QQuickItem*)> find=[&](QQuickItem* item)->QQuickItem* {
                if(item->objectName()=="prize-ceremony-action"&&item->isVisible())return item;
                for(auto* child:item->childItems())if(auto* result=find(child))return result;return nullptr;
            };
            auto* action=find(window->contentItem());check(action!=nullptr,"Ceremony touch action exists");
            capture("prizes-level-action");
            if(action)QTest::mouseClick(window,Qt::LeftButton,Qt::NoModifier,
                action->mapToScene({action->width()/2,action->height()/2}).toPoint());
            check(shell.profileRoute()=="outfits","Ceremony touch opens wardrobe");break;
        }
        case 48:
            shell.dispatch(Action::Back);check(shell.profileRoute()=="prizes"&&shell.backendAccount()->prizes()["celebrating"].toBool(),"Wardrobe returns to frozen ceremony");
            capture("prizes-level-compact");shell.dispatch(Action::Confirm);
            check(shell.backendAccount()->prizes()["pending"].toInt()==0,"Presentation acknowledges only shown rewards");
            shell.dispatch(Action::Back);check(shell.profileFocus()==11,"Collection returns to shelf entry");break;
        case 49:
            capture("prizes-profile-shelf");shell.dispatch(Action::Back);
            (*replayPrizes)();shell.backendAccount()->refreshPrizes();
            shell.setLiveGame({{"id","test-game"},{"title","Test game"}});shell.presentPostGamePrizes();*prizeWait=0;break;
        case 50:
            if(++*prizeWait<5){--*step;break;}
            check(!shell.serviceOpen(),"No ceremony over an active or minimized game");
            shell.setLiveGame({});shell.keyboard()->begin("Finishing a message","Draft",80,false,"Send");shell.presentPostGamePrizes();*prizeWait=0;break;
        case 51:
            if(++*prizeWait<5){--*step;break;}
            check(!shell.serviceOpen(),"Post-game ceremony waits for text input");shell.keyboard()->cancel();*prizeWait=0;break;
        case 52:
            if(!shell.serviceOpen()&&++*prizeWait<10){--*step;break;}
            check(shell.profileRoute()=="prizes"&&shell.backendAccount()->prizes()["celebrating"].toBool(),"Post-game pending awards open on safe shell");
            shell.dispatch(Action::LocalAction);check(shell.backendAccount()->prizes()["shelf"].toList().size()==1,"Ceremony pin is idempotent");
            capture("prizes-postgame");shell.dispatch(Action::Back);shell.dispatch(Action::Back);shell.dispatch(Action::Back);
            if(collectionOnly)*step=1000;
            break;
        case 53: {
            const QString player="11111111-1111-4111-8111-111111111111";
            auto privacy=std::make_shared<QJsonObject>(QJsonObject{{"revision","0"},{"level",true},{"shelf",true},{"history",true},{"activity",false}});
            const auto recipe=shell.trainer()->avatarDescriptor()["recipe"].toObject();
            shell.backendAccount()->setServices({[player,privacy,recipe](QByteArray method,QString path,QJsonObject body,QByteArray,trainer::BackendAccount::Reply done){
                if(path=="/v1/auth/refresh")done(200,{{"player_id",player},{"session_id","33333333-3333-4333-8333-333333333333"},{"fluxer_subject","12345"},
                    {"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},{"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}});
                else if(path=="/v1/me/profile/sharing") {if(method=="PUT"){*privacy=body;(*privacy)["revision"]="1";}done(200,*privacy);}
                else if(path.startsWith("/v1/profiles/")) {
                    QJsonObject value{{"player_id",player},{"display_name","Luna · Collector of worlds"},{"subject","2"},{"avatar",recipe},{"appearance","aurora"},{"visibility",*privacy}};
                    QJsonArray trophies;for(int i=0;i<5;++i)trophies.append(QJsonObject{{"game_id",i+1},{"title",QStringList{"Crystal adventure","Night racers","Starbound stories","Dream island","The final quest"}[i]},{"completed",i%2==0},{"earned_at","2026-10-28T12:00:00Z"}});
                    if((*privacy)["level"].toBool())value["level"]=18;
                    if((*privacy)["shelf"].toBool())value["shelf"]=trophies;
                    if((*privacy)["history"].toBool())value["history"]=trophies;
                    done(200,value);
                }else done(503,{});
            },[](QString,auto done){done(true,QJsonDocument(QJsonObject{{"refresh_token",QString(43,'r')}}).toJson());},[](QString,QByteArray,auto done){done(true);},[](QUrl){return false;},[](QString){return QByteArray();},[](QString,QByteArray){return true;}});
            shell.backendAccount()->configure("ui-visitor-fixture");window->resize(1280,720);shell.openProfile();
            check(shell.profileFocus()==0,"Profile opens on Edit");
            shell.dispatch(Action::Right);check(shell.profileFocus()==13,"Edit moves directly to privacy");
            shell.dispatch(Action::Right);shell.dispatch(Action::Right);
            check(shell.profileFocus()==12,"Wardrobe leads to inventory");
            shell.dispatch(Action::Confirm);
            check(shell.profileRoute()=="inventory" && !shell.visitorProfile()->preview(),"Inventory does not expose self-preview");
            shell.dispatch(Action::Back);
            check(shell.profileRoute()=="summary" && shell.profileFocus()==12,"Inventory restores profile focus");
            shell.openVisitorProfile(player);*prizeWait=0;break;
        }
        case 54:
            if(shell.visitorProfile()->avatarPreview().isEmpty()&&++*prizeWait<30){--*step;break;}
            check(shell.profileRoute()=="visitor"&&!shell.visitorProfile()->preview(),"Stable player ID uses the public profile projection");
            check(shell.visitorProfile()->data()["shelf"].toList().size()==5,"Visitor shelf is server-backed");capture("visitor-wide");window->resize(960,540);break;
        case 55:
            capture("visitor-compact");shell.dispatch(Action::Back);check(!shell.serviceOpen(),"Public profile closes to its source");
            shell.openProfile();shell.activate(13,"profile");shell.activate(2,"profile");break;
        case 56:
            check(!shell.visitorProfile()->sharing()["history"].toBool(),"Sharing writes the server choice");capture("visitor-sharing-compact");
            shell.dispatch(Action::Back);shell.openVisitorProfile("11111111-1111-4111-8111-111111111111");break;
        case 57:
            check(!shell.visitorProfile()->data().contains("history"),"Public profile respects private history");capture("visitor-private-compact");
            shell.dispatch(Action::Back);shell.dispatch(Action::Back);shell.openOnlineFace("chats");shell.social()->profile("2");break;
        case 58:
            check(shell.profileRoute()=="visitor"&&!shell.visitorProfile()->preview(),"Social person opens full profile");
            capture("visitor-friend-compact");shell.dispatch(Action::Back);check(!shell.serviceOpen()&&shell.onlineFace()=="chats","Friend profile returns to original Online face");
            shell.openVisitorProfile("11111111-1111-4111-8111-111111111111");check(shell.profileRoute()=="visitor","Stable player ID opens the same profile");shell.dispatch(Action::Back);break;
        case 59: {
            auto* social=shell.social();trainer::HomeSocialFixture::publish(*social,{{"state","connected"},{"userId","1"},{"name","Mika"}});
            shell.openOnlineFace("lobby");social->openLobbyForPeople();if(social->lobbyCreateOpen())social->submitLobbyDraft();
            auto* host=social->lobbyCoordinator();host->selectGame({"fixture16","A party for everyone","crates","netplay",16,{}});
            for(int i=2;i<=16;++i){
                auto* guest=new trainer::LobbyCoordinator(window);const auto id=QString::number(i),name="Player "+id;guest->configure(id,name,true);
                QObject::connect(host,&trainer::LobbyCoordinator::outgoing,guest,[guest,id](QString peer,QJsonObject packet){if(peer==id)guest->receive("1","Mika",packet);});
                QObject::connect(guest,&trainer::LobbyCoordinator::outgoing,window,[host,id,name](QString,QJsonObject packet){host->receive(id,name,packet);});
                host->invite(id);guest->answer(true);
            }
            social->chooseMyLobby(host->state()["id"].toString());window->resize(1280,720);break;
        }
        case 60:
            check(shell.social()->lobbyPlayers().size()==16,"Sixteen seats remain available");
            check(!shell.social()->myLobbiesOpen(),"Roster is visible without the lobby picker");capture("lobby-sixteen-wide");window->resize(960,540);break;
        case 61:
            capture("lobby-sixteen-compact");shell.social()->activateLobbyRoom("person:16");break;
        case 62:
            shell.social()->profile("16");check(shell.profileRoute()=="visitor","Last lobby player opens full profile");shell.dispatch(Action::Back);
            check(shell.onlineFace()=="lobby"&&shell.social()->lobbyRoomFocus()=="person:16","Profile returns to sixteenth roster player");break;
        case 63:
            shell.social()->profile("2");shell.backendAccount()->configure("ui-visitor-new-owner");
            check(shell.visitorProfile()->data().isEmpty(),"Account change clears the visible foreign profile");
            shell.activate(3,"profile");check(!shell.visitorProfile()->data().isEmpty(),"Profile refresh remains usable after account change");shell.dispatch(Action::Back);break;
        case 64:
            // Leaving a primary page restores the real local trainer owner.
            // Authenticate the isolated visitor fixture after that transition.
            shell.goToPage(0);shell.backendAccount()->configure("ui-visitor-home-options");break;
        case 65:
            shell.openVisitorProfile("11111111-1111-4111-8111-111111111111");shell.activate(2,"profile");
            check(!shell.serviceOpen()&&shell.primaryId()=="online"&&shell.onlineFace()=="chats"&&shell.social()->profileVisible(),"Social options are visible from a profile opened outside Online");
            shell.social()->closeMenu();shell.goToPage(0);shell.backendAccount()->configure("ui-visitor-home-message");break;
        case 66:
            shell.openVisitorProfile("11111111-1111-4111-8111-111111111111");shell.activate(0,"profile");
            check(shell.primaryId()=="online"&&shell.onlineFace()=="chats","Message from a UUID profile enters the existing conversation route");break;
        case 67:
            shell.dispatch(Action::Back);shell.openProfile();shell.settings()->cycleTheme();window->resize(960,540);break;
        case 68:
            capture("profile-final-dark-960");window->resize(800,450);break;
        case 69:
            capture("profile-final-dark-800");shell.dispatch(Action::Right);check(shell.profileFocus()==13,"Profile icon navigation skips removed preview");shell.dispatch(Action::Confirm);break;
        case 70:
            check(shell.profileRoute()=="privacy","Privacy icon keeps its existing action");shell.dispatch(Action::Back);shell.settings()->cycleTheme();window->resize(1280,720);break;
        case 71:
            capture("profile-final-light-1280");shell.dispatch(Action::Back);break;
        case 280:
            window->resize(1440,850);shell.openAppsFace("apps");
            trainer::HomeSocialFixture::isolateProvider(*shell.social());
            *step=245;break;
        case 281:
            click("app-cell-3");break;
        case 282:
            panel("apps");
            check(shell.apps()->menuTarget()["name"]=="Navigator","Clicked app identity");
            QTest::keyClick(window,Qt::Key_Escape);break;
        case 283:
            check(shell.apps()->menu().isEmpty(),"Escape dismisses app menu");
            shell.openOnlineFace("bazaar");break;
        case 284:
            click("bazaar-room-preview-mika");break;
        case 285:
            panel("bazaar");
            check(shell.bazaar()->selection()=="room:preview-mika","Clicked bazaar");
            QTest::mouseClick(window,Qt::LeftButton,{},QPoint(65,186));break;
        case 286:
            check(shell.bazaar()->dialog().isEmpty(),"Dismiss bazaar outside");
            shell.openOnlineFace("chats");
            trainer::HomeSocialFixture::publish(*shell.social(),{
                {"state","connected"},{"userId","self"},{"name","Player"},{"channel","dm"},
                {"friends",QVariantList{QVariantMap{{"id","mika"},{"name","Mika"},{"type",1}}}},
                {"chats",QVariantList{trainer::HomeSocialFixture::chat("dm","mika","Mika")}},
                {"messages",QVariantList{QVariantMap{{"id","m1"},{"author","mika"},{"name","Mika"},{"text","Ready for tonight?"}}}}});
            break;
        case 287:
            click("chat-contact-0");break;
        case 288:
            panel("chats");
            check(shell.social()->menuTitle()=="Mika","Clicked conversation");
            shell.dispatch(Action::Back);shell.openAppsFace("crates");
            check(shell.crates()->loadCatalogue(cratesCatalogueFixture()),"Crates sample data");
            shell.crates()->open(1,true);break;
        case 289:
            click("crate-project-5");break;
        case 290:
            panel("crates");
            check(shell.crates()->detailOpen() && shell.crates()->projectIndex()==5,"Clicked Crates project");
            click("pointer-action-details",Qt::LeftButton);break;
        case 291: {
            check(find("crates-project-popup") && !find("pointer-context-panel"),"Project details retain selection");
            shell.crates()->closeDetail();shell.openAppsFace("files");
            const auto folder=appState->path()+"/Screenshots";QDir().mkpath(folder);
            for(const auto& name:{"Sky island.png","Festival Park.png","Orbit.png"}) {
                const auto art=qEnvironmentVariable("TRAINEROS_JOURNAL_IMAGES");
                const QString image=name==QString("Sky island.png")?"egregore/13-island-seas":name==QString("Orbit.png")?"ship/01-saucer":"bazaar/20-festival-park";
                check(QImage(art.isEmpty()?":/bazaar/harbor.png":art+"/"+image+".jpg")
                    .scaledToWidth(240,Qt::SmoothTransformation).save(folder+"/"+name),"File fixture");
            }
            shell.files()->navigate(folder);break;
        }
        case 292:
            check(shell.files()->rows().size()==3,"Files sample");
            shell.files()->pick(0,false,false);shell.files()->pick(1,true,false);break;
        case 293:
            click("desktop-file-0-1");break;
        case 294:
            panel("files");check(!find("pointer-action-open") && find("pointer-action-copy"),"Group actions only");
            check(shell.files()->view()["selected"].toInt()==2,"Selected group");
            click("pointer-action-delete",Qt::LeftButton);break;
        case 295:
            check(!shell.files()->dialog().isEmpty() && !find("pointer-context-panel"),"Delete requires confirmation");
            shell.dispatch(Action::Back);shell.goToPage(0);break;
        case 296:
            click("home-game-journal-2");break;
        case 297:
            panel("games");
            check(shell.libraryTools()->gameSummary()["id"]=="journal-2" && find("pointer-action-open"),"Clicked shelf game");
            click("pointer-action-more",Qt::LeftButton);break;
        case 298:
            check(shell.libraryTools()->isOpen() && !find("pointer-context-panel"),"Full game actions reachable");
            shell.dispatch(Action::Back);break;
        case 240:
            window->resize(1440,850);shell.goToPage(0);shell.dispatch(Action::SystemMenu);break;
        case 241: {
            QQuickItem* panel=nullptr;
            for(auto* item:window->findChildren<QQuickItem*>("start-dashboard"))
                if(item->isVisible())panel=item;
            check(shell.menuOpen() && panel && panel->isVisible() && panel->width()<=920,"Bounded Start");
            capture("desktop-start");shell.controls()->edit();break;
        }
        case 242:
            check(shell.controls()->editing(),"Start editing");capture("desktop-start-edit");
            shell.controls()->edit();shell.controls()->activate("settings");break;
        case 243: {
            auto panel=window->findChild<QQuickItem*>("settings-surface");
            check(shell.service()=="settings" && panel && panel->width()<=1100 && panel->height()<=650,"Bounded Settings");
            capture("desktop-settings");shell.settings()->selectSection(6);break;
        }
        case 244:
            check(shell.settings()->sectionIndex()==6,"Desktop settings reachable");
            capture("desktop-devices");shell.dispatch(Action::Back);break;
        case 245: {
            auto apps=shell.apps();
            apps->configure(appState->path(),"desktop-preview");
            if(QFileInfo::exists("/usr/share/icons/Papirus/index.theme"))QIcon::setThemeName("Papirus");
            QJsonArray rows;
            const QStringList icons{"accessories-calculator","folder","audio-x-generic","internet-web-browser","utilities-terminal","accessories-text-editor"};
            const QStringList labels{"Calculator","Files","Music","Navigator","Terminal","Text Editor"};
            const QStringList sections{"Utility","System","AudioVideo","Network","System","Utility"};
            for(int i=0;i<icons.size();++i)
                rows.append(QJsonObject{{"id",icons[i]},{"name",labels[i]},{"icon",icons[i]},{"categories",QJsonArray{sections[i]}}});
            apps->accept({{"event","catalogue"},{"rows",rows}});apps->accept({{"event","ready"}});
            for(int i=0;i<4;++i){apps->options(i);apps->menuAction(0);}
            apps->accept({{"event","state"},{"running",QJsonArray{"folder","accessories-text-editor","utilities-terminal"}}});
            if(shortcuts)*step=410;else if(pointerOnly)*step=281;else shell.toggleQuickApps();break;
        }
        case 246: {
            auto dock=window->findChild<QQuickItem*>("quick-apps-drawer");
            check(shell.quickAppsOpen() && dock && dock->width()>400 && dock->width()<600 && shell.apps()->rail().size()==6,"Quick Apps follows distinct entries");
            capture("desktop-quick-apps");shell.dispatch(Action::Right);shell.dispatch(Action::LocalAction);break;
        }
        case 247:
            check(!shell.apps()->menu().isEmpty() && shell.apps()->focusIndex()==1,"Quick Apps actions");
            shell.dispatch(Action::Back);
            {
                auto layout=shell.dashboard()->defaultDesktopLayout();
                layout.append(QVariantMap{{"id","folder:tools"},{"title","Tools"},{"w",1},{"h",1}});
                for(const auto& id:QStringList{"accessories-calculator","utilities-terminal","accessories-text-editor"})
                    layout.append(QVariantMap{{"id","app:"+id},{"folder","folder:tools"},{"w",1},{"h",1}});
                check(shell.dashboard()->saveDesktopLayout(layout),"Saved Apps folder");
            }
            *step=260;break;
        case 260:
            check(shell.apps()->rail().size()==7,"Folder available from Home");
            shell.apps()->open(4,true);break;
        case 261:
            check(shell.apps()->quickFolder()=="folder:tools" && shell.apps()->rail().size()==3,"Saved members in Quick Apps");
            capture("desktop-quick-folder");shell.dispatch(Action::Back);
            check(shell.quickAppsOpen() && shell.apps()->focusIndex()==4,"Back restores folder focus");
            shell.dispatch(Action::Back);
            shell.dashboard()->saveDesktopLayout(shell.dashboard()->defaultDesktopLayout());
            shell.dispatch(Action::ToggleContinue);*step=248;break;
        case 248: {
            auto drawer=window->findChild<QQuickItem*>("continue-drawer");
            check(shell.drawerOpen() && drawer && drawer->width()>1100 && shell.drawerGames().size()>=4,"Full Recent drawer");
            capture("desktop-recent");shell.setDrawerSource("favorites");break;
        }
        case 249:
            check(shell.drawerGames().size()==3 && shell.drawerSource()=="favorites","Favorites source");
            capture("desktop-favorites");shell.selectDrawerGame("favorite:journal-1");break;
        case 250:
            check(!shell.drawerOpen() && shell.home()["adventureId"]=="journal-1" && shell.primaryId()=="home","Select for Home");
            window->resize(1160,680);shell.dispatch(Action::SystemMenu);shell.controls()->activate("settings");break;
        case 251:
            capture("desktop-settings-compact");shell.settings()->cycleTheme();break;
        case 252:
            capture("desktop-settings-dark");shell.settings()->cycleTheme();break;
        case 100:
            window->resize(1440,850);shell.openProfile();shell.activate(3,"profile");break;
        case 101:
            check(shell.hall()->route()=="achievements" && shell.hall()->rows().size()>20,"Integrated game and achievement rows");
            capture("profile-achievements");shell.dispatch(Action::Right);break;
        case 102: {
            check(shell.hall()->rowIndex()==1,"Move badge selection");
            auto query=window->findChild<QQuickItem*>("ra-search");
            if(query) {
                QTest::mouseClick(window,Qt::LeftButton,{},query->mapToScene(query->boundingRect().center()).toPoint());
                for(auto key:{Qt::Key_C,Qt::Key_R,Qt::Key_Y})QTest::keyClick(window,key);
                QTest::keyClick(window,Qt::Key_Return);
            }
            break;
        }
        case 103: {
            check(shell.hall()->selectedGame()=="crystal-sample","Search selects matching set");
            auto query=window->findChild<QQuickItem*>("ra-search");
            if(query)query->setProperty("text","");
            shell.hall()->browseGame("emerald-sample");
            check(shell.hall()->rowIndex()==1,"Badge selection survives changing games");
            shell.dispatch(Action::Confirm);break;
        }
        case 104:
            check(shell.hall()->route()=="achievement-detail","Open achievement");
            shell.dispatch(Action::Back);shell.dispatch(Action::Back);
            check(shell.profileRoute()=="summary","Collection returns to profile");
            shell.activate(2,"profile");break;
        case 105:
            capture("profile-story");shell.dispatch(Action::Down);shell.dispatch(Action::Confirm);break;
        case 106:
            check(shell.overviewFace()=="screens" && shell.album()->count()==11,"Story opens recent photos");
            shell.dispatch(Action::Right);break;
        case 107: {
            capture("profile-screens");
            auto button=window->findChild<QQuickItem*>("screens-grid");
            check(button,"Grid control");
            if(button)QTest::mouseClick(window,Qt::LeftButton,{},button->mapToScene(button->boundingRect().center()).toPoint());
            break;
        }
        case 108:
            check(window->findChild<QQuickItem*>("screens-contact-sheet") && window->findChild<QQuickItem*>("screens-contact-sheet")->isVisible(),"Grid visible");
            check(shell.album()->index()==1,"Grid keeps selected photo");capture("profile-grid");
            shell.dispatch(Action::Confirm);break;
        case 109:
            check(shell.album()->expanded() && window->findChild<QQuickItem*>("screens-full-photo"),"Fullscreen photo");
            QTest::keyClick(window,Qt::Key_Escape);
            *step=120;break;
        case 120:
            check(!shell.album()->expanded() && shell.album()->index()==1 && shell.overviewFace()=="screens","Back restores selected photo");
            shell.album()->chooseKind("exit");shell.album()->chooseFilter(1);
            check(shell.album()->count()==1,"Game and type intersect");
            shell.album()->switchLibrary();check(!shell.album()->count(),"Favorites keep both filters");
            shell.album()->chooseFilter(0);check(shell.album()->count()==1,"Favorite visible with type");
            shell.album()->switchLibrary();shell.album()->chooseKind("");
            window->resize(860,510);*step=110;break;
        case 110:
            capture("grid-compact");shell.dispatch(Action::Back);
            check(shell.overviewFace()=="summary" && shell.profileRoute()=="story","Back to story");break;
        case 111:
            capture("story-compact");shell.dispatch(Action::Back);shell.activate(3,"profile");break;
        case 112:
            capture("ra-compact");shell.dispatch(Action::Back);
            shell.settings()->cycleTheme();shell.activate(2,"profile");window->resize(1920,1080);break;
        case 113:
            capture("story-dark");shell.dispatch(Action::Confirm);break;
        case 114:
            capture("screens-dark");shell.dispatch(Action::Back);shell.dispatch(Action::Back);shell.activate(3,"profile");break;
        case 115:
            capture("ra-dark");shell.dispatch(Action::Back);shell.dispatch(Action::Back);break;
        default:
            check(warnings==0,"QML warnings during Online navigation");
            if(!directory.isEmpty()){QFile f(directory+"/online-report.json");if(f.open(QIODevice::WriteOnly))f.write(QJsonDocument(QJsonObject{{"warnings",warnings},{"success",diagnostics.isEmpty()},{"diagnostics",QJsonArray::fromStringList(diagnostics)}}).toJson());}
            completed=true;timer->stop();QCoreApplication::exit(diagnostics.isEmpty()?0:1);
        }
    });timer->start();
}
