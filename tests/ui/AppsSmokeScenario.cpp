#include <algorithm>
#include "AppsSmokeScenario.h"
#include <QTemporaryDir>
#include <QSettings>
#include <QJsonArray>
#include <QJsonDocument>
#include <QIcon>
#include <QFileInfo>
#include <QTimer>
#include <QFile>
#include <QImage>
#include <QQuickItem>
#include <QtTest>
#include <cmath>
#include <memory>
using namespace trainer;
namespace {
QQuickItem* appsItem(QQuickItem* parent,const QString& name) {
    if(!parent)return nullptr;
    if(parent->objectName()==name)return parent;
    for(auto* child:parent->childItems())if(auto* match=appsItem(child,name))return match;
    return nullptr;
}
}
void startAppsSmoke(QQuickWindow* window,ShellController& shell,ControllerInput& input,SDL_Joystick* joystick,
        const QString& directory,bool& completed,int& warnings,QStringList& diagnostics) {
    auto temporary=std::make_shared<QTemporaryDir>();auto step=std::make_shared<int>(-12);auto failed=std::make_shared<bool>(false);
    const auto previousProfile = QSettings().value("display/profile");
    const auto originalSize = window->size();
    const auto setProfile = [&shell](const QVariant& profile) {
        QSettings settings;
        if (profile.isValid()) settings.setValue("display/profile", profile);
        else settings.remove("display/profile");
        emit shell.settings()->changed();
    };
    const auto savedLayout=shell.dashboard()->desktopLayout();
    auto addedTile=std::make_shared<QString>();
    auto timer=new QTimer(window);timer->setInterval(350);
    QObject::connect(timer,&QTimer::timeout,window,[=,&shell,&input,&completed,&warnings,&diagnostics]{
        auto* flow=shell.apps();
        const auto check=[&](bool ok,const QString& why){if(!ok){*failed=true;diagnostics<<why;}};
        const auto press=[&](SDL_GameControllerButton button){SDL_JoystickSetVirtualButton(joystick,button,1);input.poll();SDL_JoystickSetVirtualButton(joystick,button,0);input.poll();};
        const auto capture=[&](const QString& name){auto image=window->grabWindow();check(!image.isNull(),"Empty Apps frame");if(!directory.isEmpty())check(image.save(directory+'/'+name+".png"),"Failed to save Apps frame");};
        switch((*step)++) {
        case -12:
            window->resize(1600,900);
            setProfile("desktop");
            shell.goToPage(0);
            break;
        case -11: {
            auto* home=appsItem(window->contentItem(),"desktop-home");
            check(home && home->isVisible(),"Desktop dashboard present");
            shell.dispatch(Action::ContextMenu);
            check(home && home->property("panel").toString()=="Edit Home","Controller opens the layout editor");
            shell.dispatch(Action::Confirm);
            shell.dispatch(Action::Confirm);
            if(home)*addedTile=home->property("selected").toString();
            check(!addedTile->isEmpty() && std::none_of(savedLayout.begin(),savedLayout.end(),[&](const auto& row){ return row.toMap()["id"].toString()==*addedTile; }),"Added a new dashboard tile");
            if(home) QMetaObject::invokeMethod(home,"save");
            check(shell.dashboard()->desktopLayout().size()==savedLayout.size()+1,"Saved dashboard");
            break;
        }
        case -10: {
            auto* home=appsItem(window->contentItem(),"desktop-home");
            window->resize(850,540);
            if(home) check(home->property("selected").toString()==*addedTile,"Dashboard retains focused tile after resize");
            setProfile("tv");
            break;
        }
        case -9:
            check(!appsItem(window->contentItem(),"desktop-home"),"TV does not instantiate the desktop editor");
            setProfile("desktop");
            break;
        case -8: {
            auto* home=appsItem(window->contentItem(),"desktop-home");
            check(home && home->isVisible() && shell.dashboard()->desktopLayout().size()==savedLayout.size()+1,"Layout survives TV round trip");
            shell.dashboard()->saveDesktopLayout(savedLayout);
            break;
        }
        case -7:
            window->resize(960,540);
            setProfile("desktop");
            shell.goToPage(0);
            break;
        case -6: {
            auto* viewport = appsItem(window->contentItem(), "viewport");
            auto* lastTab = appsItem(window->contentItem(), "primary-tab-" + QString::number(shell.primaryNames().size()-1));
            check(lastTab && lastTab->isVisible() && viewport
                && qAbs(lastTab->mapToItem(viewport, QPointF(lastTab->width(), 0)).x() + 12 - viewport->width()) < 1,
                "Last Home navigation key meets the right rim");
            capture("compact-home");
            shell.openAppsFace("files");
            break;
        }
        case -5: {
            auto* tabs=appsItem(window->contentItem(),"primary-tabs");
            auto* viewport=appsItem(window->contentItem(),"viewport");
            auto* faces=appsItem(window->contentItem(),"navigation-chassis");
            check(tabs && viewport && qAbs(tabs->x()+tabs->width()+12-viewport->width())<1
                && faces && !faces->property("inHeader").toBool(), "Compact header fills the top edge");
            capture("compact-files");
            break;
        }
        case -4:
            window->resize(1440,810);
            setProfile("handheld");
            shell.openAppsFace("files");
            break;
        case -3: case -2: case -1: {
            const auto profile = shell.settings()->displayProfile();
            const bool desktop = profile == "desktop";
            auto item = [&](const QString& name){ return appsItem(window->contentItem(),name); };
            auto* tabs = item("primary-tabs");
            auto* faces = item("navigation-chassis");
            auto* viewport = item("viewport");
            auto* grid = item("apps-grid");
            const bool files = shell.appsFace()=="files";
            auto* tools = item(files ? "files-tools-tab" : "browser-tools-tab");
            auto* footer = item("chassis-footer");
            auto* brand = item("brand-extension");
            auto* home = item("primary-tab-0");
            auto* apps = item("primary-tab-4");
            check(brand && viewport && tabs && qAbs(brand->width() - std::min(332.0, std::floor(viewport->width() * .35))) < 1
                && tabs->x() == brand->width() && home && home->height() == 53 && apps && apps->height() == 74,
                profile + " original chassis and active key geometry");
            check(tabs && viewport && (desktop ? tabs->property("keyWidth").toReal() <= 124 :
                qAbs(tabs->x()+tabs->width()+12-viewport->width()) < 1), profile+" primary tab width");
            if (desktop)
                check(tabs && faces && viewport && faces->property("inHeader").toBool()
                    && qAbs((faces->x()-tabs->x()-tabs->width()) - (viewport->width()-23-faces->x()-faces->width())) <= 1
                    && faces->x() >= tabs->x()+tabs->width()+5,
                    "Desktop subtabs are centered between the primary keys and the inner rim");
            auto* statusHandle = item("desktop-status-handle");
            auto* quickHandle = item("quick-apps-drawer");
            check(statusHandle && statusHandle->isVisible() == desktop, profile + " status handle visibility");
            if (desktop && statusHandle && quickHandle && viewport) {
                const auto left = quickHandle->mapToItem(viewport, QPointF(0,0));
                const auto right = statusHandle->mapToItem(viewport, QPointF(statusHandle->width(),0));
                check(qAbs(viewport->width()-right.x()-left.x()) < 1 && qAbs(left.y()-right.y()) < 1,
                    "Lower handles share a baseline and equal outer margins");
            }
            check(desktop || (faces && !faces->property("inHeader").toBool()
                && grid && grid->property("columns").toInt()==5), profile+" console navigation and grid");
            if(desktop && files) {
                auto* toolbar=item("desktop-files-toolbar");
                check(tools && !tools->isVisible() && toolbar && toolbar->isVisible() && footer && faces && viewport
                      && toolbar->mapToItem(viewport,QPointF()).y()>=faces->mapToItem(viewport,QPointF(0,faces->height())).y()
                      && toolbar->mapToItem(viewport,QPointF(0,toolbar->height())).y()<footer->y(),
                      "Desktop Files uses the inline toolbar between the header and footer");
            } else {
                check(tools && tools->isVisible() && footer && qAbs(tools->y()+tools->height()-footer->y())<1,
                      profile+" tools meet the footer");
            }
            capture(profile+(files ? "-files" : "-browser"));
            if (profile=="handheld") { setProfile("tv"); shell.openAppsFace("browser"); }
            else if (profile=="tv") { setProfile("desktop"); shell.openAppsFace("files"); }
            else { shell.openAppsFace("apps"); setProfile(previousProfile); window->resize(originalSize); }
            break;
        }
        case 0: {
            flow->configure(temporary->path(),"apps-smoke");QJsonArray rows;
            for(int i=0;i<28;++i)rows.append(QJsonObject{{"id",QString("app-%1.desktop").arg(i,2,10,QChar('0'))},{"name",QString("Application %1").arg(i,2,10,QChar('0'))}});
            flow->accept({{"event","catalogue"},{"rows",rows}});flow->accept({{"event","ready"}});
            shell.goToSection("social");press(SDL_CONTROLLER_BUTTON_RIGHTSHOULDER);break;
        }
        case 1:
            check(shell.page()==4,"R1 did not reach Apps");check(shell.primaryNames().last()=="Apps","Apps is not a primary");
            check(window->findChild<QObject*>("apps-grid") && window->findChild<QObject*>("apps-grid")->property("count").toInt()==28,"Application catalog was not rendered");
            check(shell.navigationState()["page"].toString()=="apps","Apps checkpoint identity");
            press(SDL_CONTROLLER_BUTTON_DPAD_RIGHT);check(flow->focusIndex()==1,"Apps controller focus");
            press(SDL_CONTROLLER_BUTTON_DPAD_DOWN);check(flow->focusIndex()==6,"Five-column navigation must preserve the focused column");
            press(SDL_CONTROLLER_BUTTON_DPAD_UP);check(flow->focusIndex()==1,"Up must return to the same column");
            press(SDL_CONTROLLER_BUTTON_BACK);break;
        case 2:
            check(flow->menu().size()==4,"Select did not open Apps options");capture("apps-options");
            press(SDL_CONTROLLER_BUTTON_B);check(flow->rail().size()==1,"Favorite missing");
            press(SDL_CONTROLLER_BUTTON_BACK);press(SDL_CONTROLLER_BUTTON_DPAD_DOWN);press(SDL_CONTROLLER_BUTTON_B);break;
        case 3:
            check(flow->rows().size()==27,"Hide did not remove catalog entry");check(flow->rail().isEmpty(),"Hidden favorite stayed in rail");
            flow->options(0);flow->menuAction(2);break;
        case 4:
            check(flow->hiddenView(),"Hidden apps context action failed");check(flow->rows().size()==1,"Hidden app missing");capture("apps-hidden");
            flow->options(0);flow->menuAction(1);flow->showHidden();
            flow->accept({{"event","state"},{"running",QJsonArray{"app-00.desktop"}},{"current",""}});
            press(SDL_CONTROLLER_BUTTON_Y);break;
        case 5:
            check(flow->railFocused(),"X cannot reach running/favorite apps");
            if (const auto preview=qEnvironmentVariable("TRAINEROS_APPS_PREVIEW_CATALOGUE");!preview.isEmpty()) {
                QFile file(preview);check(file.open(QIODevice::ReadOnly),"Cannot read real preview catalogue");
                const auto catalogue=QJsonDocument::fromJson(file.readAll()).object();
                int actualIcons=0;
                for(const auto& value:catalogue["rows"].toArray()) {
                    const auto icon=value.toObject()["icon"].toString();
                    if (!(QFileInfo(icon).isAbsolute()?QIcon(icon):QIcon::fromTheme(icon)).pixmap(64,64).isNull())++actualIcons;
                    else diagnostics<<"Missing installed icon: "+value.toObject()["name"].toString()+" ("+icon+")";
                }
                check(actualIcons>=10,"Real application icon theme did not resolve");
                diagnostics<<QString("Real catalogue icons resolved: %1 / %2").arg(actualIcons).arg(catalogue["rows"].toArray().size());
                flow->accept(catalogue);
                for(int i=0;i<4;++i){flow->options(i);flow->menuAction(0);}
                flow->select(0,true);
            }
            check(shell.quickAppsOpen(),"Global Quick Apps did not open");capture("apps-workspace");
            press(SDL_CONTROLLER_BUTTON_LEFTSHOULDER);check(shell.page()==3,"L1 did not leave Apps");press(SDL_CONTROLLER_BUTTON_RIGHTSHOULDER);
            window->resize(800,450);shell.toggleQuickApps();break;
        case 6:
            capture("apps-800");shell.toggleQuickApps();flow->select(27);break;
        case 7:
            capture("apps-scrolled-800");check(flow->focusIndex()==27,"Pointer focus and scrolling");
            shell.goToPage(ShellController::HomePage);flow->accept({{"event","foreground"},{"id","app-00.desktop"}});break;
        case 8: {
            // No corner control remains over an ordinary application's content.
            auto* overlay=window->findChild<QQuickWindow*>("app-controls-window");
            check(overlay&&!overlay->isVisible(),"App Home is visible before Home is pressed");
            if(overlay)overlay->resize(960,540);
            flow->accept({{"event","controls"}});break;
        }
        case 9: {
            auto* overlay=window->findChild<QQuickWindow*>("app-controls-window");
            check(flow->controlsOpen()&&overlay&&overlay->isVisible(),"Application Home missing");
            if(overlay&&!directory.isEmpty())check(overlay->grabWindow().save(directory+"/app-home-light.png"),"App Home screenshot failed");
            flow->accept({{"event","action"},{"action","down"}});check(flow->controlIndex()==1,"Home cannot select Minimize");
            shell.settings()->cycleTheme(1);break;
        }
        case 10: {
            auto* overlay=window->findChild<QQuickWindow*>("app-controls-window");
            if(overlay&&!directory.isEmpty())check(overlay->grabWindow().save(directory+"/app-home-dark.png"),"Dark App Home screenshot failed");
            flow->accept({{"event","action"},{"action","back"}});check(!flow->controlsOpen(),"Back did not return to app");
            flow->accept({{"event","controls"}});break;
        }
        case 11: {
            auto* overlay=window->findChild<QQuickWindow*>("app-controls-window");
            auto* minimize=overlay?appsItem(overlay->contentItem(),"app-home-action-1"):nullptr;
            check(minimize,"Minimize touch target missing");
            if(minimize)QTest::mouseClick(overlay,Qt::LeftButton,Qt::NoModifier,minimize->mapToScene(QPointF(minimize->width()/2,minimize->height()/2)).toPoint());
            check(!flow->controlsOpen(),"Touch did not minimize");
            flow->accept({{"event","shell"}});check(shell.page()==ShellController::HomePage,"Minimize lost the launching Home page");
            shell.settings()->cycleTheme(1);window->showNormal();window->resize(960,540);
            QJsonArray running;for(int i=0;i<20;++i)running.append(QString("app-%1.desktop").arg(i,2,10,QChar('0')));
            flow->accept({{"event","state"},{"running",running},{"current",""}});
            shell.toggleQuickApps();flow->select(flow->rail().size()-1,true);break;
        }
        case 12: {
            check(flow->rail().size()==20,"Quick Apps lost running apps or duplicated a favorite");
            auto* slot=appsItem(window->contentItem(),"quick-app-slot-19");
            check(slot,"Last running app has no Quick Apps icon");
            if(slot){const auto position=slot->mapToScene(QPointF(slot->width()/2,slot->height()/2));check(position.x()>0&&position.x()<window->width(),"Focused running app scrolled outside the screen");}
            capture("quick-apps-running");
            shell.openAppsFace("crates");flow->accept({{"event","error"},{"message","Application could not open"}});
            check(shell.notice()=="Application could not open","Crates launch error was hidden");break;
        }
        case 13:
            flow->accept({{"event","foreground"},{"id","art.abysstail.octofox.ship-home.desktop"}});
            flow->accept({{"event","controls"}});
            break;
        case 14: {
            auto* ship=window->findChild<QQuickWindow*>("ship-home-window");
            auto* generic=window->findChild<QQuickWindow*>("app-controls-window");
            check(ship && ship->isVisible() && generic && !generic->isVisible(),"Ship opened the generic app menu");
            if(ship && !directory.isEmpty())check(ship->grabWindow().save(directory+"/ship-home-menu.png"),"Ship Home capture failed");
            flow->accept({{"event","action"},{"action","down"}});
            flow->accept({{"event","action"},{"action","down"}});
            auto* save=ship?appsItem(ship->contentItem(),"ship-home-action-2"):nullptr;
            check(save && save->property("selected").toBool() && save->property("label").toString()=="Save and exit","Ship save action missing");
            flow->accept({{"event","action"},{"action","back"}});
            check(!flow->controlsOpen(),"Back did not dismiss Ship Home");
            break;
        }
        default:
            check(warnings==0,"Apps QML warnings");completed=true;timer->stop();
            if(!directory.isEmpty()){QFile file(directory+"/apps-verification.txt");if(file.open(QIODevice::WriteOnly))file.write(((*failed?QString("FAILED\n"):QString("PASSED\n"))+diagnostics.join('\n')).toUtf8());}
            QCoreApplication::exit(*failed?1:0);break;
        }
    });timer->start();
}
