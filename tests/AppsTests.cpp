#include "features/apps/AppsController.h"
#include <QtTest>
#include <QTemporaryDir>
#include <QJsonObject>
#include <QJsonArray>
#include <QPointer>
#include <QSignalSpy>
#include <QFile>
#include <QStandardPaths>
using namespace trainer;
class AppsTests:public QObject {
    Q_OBJECT
    static void seed(AppsController& apps) {
        apps.accept({{"event","catalogue"},{"rows",QJsonArray{
            QJsonObject{{"id","z.desktop"},{"name","Writer"}},
            QJsonObject{{"id","a.desktop"},{"name","Calculator"}},
            QJsonObject{{"id","a.desktop"},{"name","Duplicate"}}}}});
        apps.accept({{"event","ready"}});
    }
private slots:
    void desktopFolderUsesRealApplicationIdentity() {
        AppsController apps;
        seed(apps);
        apps.setDesktopFolders({QVariantMap{{"id","folder:1"},{"name","Office"},{"folder",true},{"members",QStringList{"z.desktop"}}}});
        apps.open(0);
        QCOMPARE(apps.rows().size(),2);
        QCOMPARE(apps.rows().last().toMap().value("id").toString(),QString("z.desktop"));
        QSignalSpy requests(&apps,&AppsController::commandRequested);
        apps.open(1);
        QCOMPARE(requests.last().first().toJsonObject().value("id").toString(),QString("z.desktop"));
        apps.dispatch(Action::Back);
        QCOMPARE(apps.rows().first().toMap().value("id").toString(),QString("folder:1"));
        apps.setDesktopFolders({});
        QVERIFY(!apps.rows().first().toMap().value("folder").toBool());
    }
    void quickAppsGroupsWindowsAndFocusesChosenWindowId() {
        AppsController apps;
        const QJsonArray choices{
            QJsonObject{{"id","41"},{"label","Notes"}},
            QJsonObject{{"id","58"},{"label","Draft"}}
        };
        apps.accept({{"event","ready"}});
        apps.accept({{"event","workspace"},{"layout",QJsonObject{{"mode","workspace"}}}});
        apps.accept({{"event","catalogue"},{"rows",QJsonArray{
            QJsonObject{{"id","writer.desktop"},{"name","Writer"},{"windowChoices",choices}},
            QJsonObject{{"id","window:58"},{"name","Draft"},{"groupChild",true}}
        }}});
        apps.accept({{"event","state"},{"running",QJsonArray{"writer.desktop","window:58"}}});
        QCOMPARE(apps.rail().size(),1);
        QSignalSpy commands(&apps,&AppsController::commandRequested);
        apps.open(0,true);
        QCOMPARE(apps.menu().size(),2);
        QVERIFY(commands.isEmpty());
        apps.menuAction(1);
        QCOMPARE(commands.size(),1);
        const auto command=commands.takeFirst().first().toJsonObject();
        QCOMPARE(command["action"].toString(),QString("choose-window"));
        QCOMPARE(command["target"].toString(),QString("58"));
        QVERIFY(apps.menu().isEmpty());
    }
    void resizedGridKeepsSelectionAndUsesVisibleRowWidth() {
        AppsController apps;
        QJsonArray rows;
        for (int i=0; i<24; ++i) {
            const auto name=QString::number(i).rightJustified(2,'0');
            rows.append(QJsonObject{{"id",name},{"name",name}});
        }
        apps.accept({{"event","catalogue"},{"rows",rows}});
        apps.select(3);
        QVERIFY(apps.setProperty("gridColumns",10));
        apps.dispatch(Action::Down);
        QCOMPARE(apps.focusIndex(),13);
        QVERIFY(apps.setProperty("gridColumns",5));
        QCOMPARE(apps.focusIndex(),13);
        apps.dispatch(Action::Up);
        QCOMPARE(apps.focusIndex(),8);
    }
    void shipNeedsVerifiedPlayerFromHeaderAppsAndQuickApps() {
        AppsController apps;
        const auto id=AppsController::shipDesktopId;
        apps.accept({{"event","catalogue"},{"rows",QJsonArray{QJsonObject{{"id",id},{"name","Ship Home"}}}}});
        apps.accept({{"event","ready"}});
        apps.accept({{"event","state"},{"running",QJsonArray{id}}});
        QSignalSpy commands(&apps,&AppsController::commandRequested), prompts(&apps,&AppsController::shipSignInRequired);
        apps.openDesktopId(id);apps.open(0);apps.open(0,true);
        QCOMPARE(prompts.count(),3);QVERIFY(commands.isEmpty());
        apps.shipPlayer=[]{return QStringLiteral("verified-player");};
        apps.openDesktopId(id);
        QCOMPARE(commands.last()[0].toJsonObject()["id"].toString(),id);
    }
    void optionalContentPrecedesLaunchAndCanBeCancelled_data() {
        QTest::addColumn<bool>("fromFolder");
        QTest::addColumn<bool>("closeAfterCancel");
        QTest::newRow("direct") << false << false;
        QTest::newRow("desktop-folder") << true << false;
        QTest::newRow("cancel-and-quit") << false << true;
    }
    void optionalContentPrecedesLaunchAndCanBeCancelled() {
        QFETCH(bool, fromFolder);
        QFETCH(bool, closeAfterCancel);
        QTest::failOnWarning(QRegularExpression("^QProcess: Destroyed while process"));
        QTemporaryDir dir;
        QVERIFY(dir.isValid());
        const auto python=QStandardPaths::findExecutable("python3");
        if(python.isEmpty())QSKIP("Python 3 not installed");
        auto script=[&dir](const QString& name,const QByteArray& code){
            QFile file(dir.filePath(name));
            return file.open(QIODevice::WriteOnly|QIODevice::Truncate) && file.write(code)==code.size();
        };
        QVERIFY(script("apps-service.py",R"PY(
import json,sys
row=dict(id='art.abysstail.octofox.ship-home.desktop',name='Ship Home',downloadable=True)
def send(event, **kw):
    print(json.dumps(dict(event=event,**kw)), flush=True)
send('catalogue',rows=[row])
send('ready')
for line in sys.stdin:
    msg=json.loads(line)
    if msg['command']=='launch':
        assert msg['prepared'] and msg['ship_key']
        send('foreground',id=msg['id'],pid='910')
)PY"));
        const auto progress=QByteArray("import time,os\nassert not os.getenv('OCTOFOX_SHIP_LAUNCH')\nprint('Testing 30%',flush=True)\n");
        QVERIFY(script("optional_app.py",progress+"time.sleep(30)\n"));
        AppsController apps;
        auto player=QStringLiteral("first");
        apps.shipPlayer=[&player]{return player;};
        apps.start(python,dir.filePath("apps-service.py"),false);
        QTRY_VERIFY(apps.ready());
        const auto id=AppsController::shipDesktopId;
        QSignalSpy commands(&apps,&AppsController::commandRequested), errors(&apps,&AppsController::launchFailed);
        if (fromFolder) {
            apps.setDesktopFolders({QVariantMap{{"id","folder:games"},{"name","Games"},{"folder",true},
                                                {"members",QStringList{id}}}});
            apps.open(0);
            QCOMPARE(apps.rows().size(),2);
            QCOMPARE(apps.rows().at(1).toMap()["id"].toString(),id);
        }
        const auto openShip = [&] {
            if (fromFolder) apps.open(1);
            else apps.openDesktopId(id);
        };
        QSignalSpy prompts(&apps,&AppsController::shipSignInRequired);
        player.clear();
        openShip();
        QCOMPARE(prompts.count(),1);
        QVERIFY(!apps.preparingContent());
        QVERIFY(commands.isEmpty());
        player="first";
        openShip();
        QTRY_COMPARE(apps.contentStage(),QStringLiteral("Testing 30%"));
        QVERIFY(apps.preparingContent());
        apps.accept({{"event","state"},{"launching",""}});
        QCOMPARE(apps.openingTitle(),QStringLiteral("Ship Home"));
        openShip();
        QVERIFY(commands.isEmpty());
        QPointer<QProcess> download = apps.findChild<QProcess*>();
        QVERIFY(download);
        QSignalSpy finished(download, &QProcess::finished);
        apps.cancelContent();
        QVERIFY(apps.openingTitle().isEmpty());
        QVERIFY(!apps.preparingContent());
        if (closeAfterCancel) return; // No further event loop turn before controller destruction.
        // Exercise deferred deletion before Qt delivers the process exit notification.
        QCoreApplication::sendPostedEvents(download, QEvent::DeferredDelete);
        QVERIFY(script("optional_app.py",progress+"time.sleep(.15)\n"));
        openShip();
        player="second";
        QTRY_COMPARE(finished.count(),1);
        QTRY_VERIFY(download.isNull());
        QTRY_COMPARE(errors.count(),1);
        QVERIFY(commands.isEmpty());
        QVERIFY(apps.openingTitle().isEmpty());
        QVERIFY(script("optional_app.py",progress+"raise SystemExit('Check storage and retry.')\n"));
        openShip();
        QTRY_COMPARE(errors.count(),2);
        QCOMPARE(apps.status(),QStringLiteral("Check storage and retry."));
        QVERIFY(commands.isEmpty());
        QVERIFY(script("optional_app.py",progress));
        openShip();
        QTRY_COMPARE(apps.current(),id);
        QCOMPARE(commands.count(),1);
        QVERIFY(commands.first()[0].toJsonObject()["prepared"].toBool());
        QVERIFY(!apps.preparingContent());
    }
    void bazaarUsesDedicatedEntryButRetainsManagedLifecycle() {
        for(const QString id: {"org.traineros.bazaar-preview.desktop","org.traineros.bazaar-island.desktop",
                               "org.traineros.bazaar-station.desktop","org.traineros.bazaar-clan.desktop"}) {
        AppsController apps;QSignalSpy commands(&apps,&AppsController::commandRequested);
        QVERIFY(!apps.hasDesktopId(id));
        apps.accept({{"event","catalogue"},{"rows",QJsonArray{QJsonObject{{"id",id},{"name","Bazaar"}}}}});
        apps.accept({{"event","ready"}});QVERIFY(apps.hasDesktopId(id));QVERIFY(apps.rows().isEmpty());
        apps.setDesktopFolders({QVariantMap{{"id","folder:links"},{"name","Links"},{"folder",true},
                                            {"members",QStringList{id}}}});
        apps.open(0);
        QCOMPARE(apps.rows().size(),1);
        QCOMPARE(apps.rows().first().toMap()["id"].toString(),QStringLiteral("folder:back"));
        QVERIFY(commands.isEmpty());
        apps.dispatch(Action::Back);
        apps.openDesktopId(id);QCOMPARE(commands.last()[0].toJsonObject()["id"].toString(),id);
        apps.accept({{"event","foreground"},{"id",id},{"pid","123"}});
        QCOMPARE(apps.current(),id);QCOMPARE(apps.rail().size(),1);
        apps.control(1);QCOMPARE(commands.last()[0].toJsonObject()["command"].toString(),"minimize");
        apps.accept({{"event","shell"}});QVERIFY(apps.current().isEmpty());
        apps.accept({{"event","catalogue"},{"rows",QJsonArray{}}});QVERIFY(!apps.hasDesktopId(id));
        }
    }
    void managedGamesUseGameLifecycleAndStayInQuickApps() {
        AppsController apps;QString requested;int launches=0;
        apps.launchManagedGame=[&](const QString& id){requested=id;++launches;return QString();};
        apps.launchGuard=[]{return QString("Ordinary apps blocked during game");};
        apps.accept({{"event","catalogue"},{"rows",QJsonArray{QJsonObject{{"id","game.desktop"},{"name","Game"},{"gameId","steam:42"}}}}});
        QSignalSpy commands(&apps,&AppsController::commandRequested);
        apps.open(0);QCOMPARE(requested,"steam:42");QVERIFY(commands.isEmpty());
        apps.setGameState({{"id","game:steam:42"},{"gameId","steam:42"},{"name","Game"}},true);
        QCOMPARE(apps.rail().size(),1);QVERIFY(apps.rail().first().toMap()["minimized"].toBool());
        apps.accept({{"event","state"},{"running",QJsonArray{}},{"current",""}});QCOMPARE(apps.rail().size(),1);
        apps.open(0,true);QCOMPARE(launches,2);
        apps.setGameState({},false);QVERIFY(apps.rail().isEmpty());
        apps.setGameState({{"id","game:crates:fixture"},{"gameId","crates:fixture"},{"name","Crate game"}},true);
        QCOMPARE(apps.rail().size(),1);apps.open(0,true);QCOMPARE(requested,"crates:fixture");
        apps.setGameState({},false);QVERIFY(apps.rail().isEmpty());
    }
    void helperCrashReconnectsAndRestoresQuickApps() {
        const auto python=QStandardPaths::findExecutable("python3");if(python.isEmpty())QSKIP("Python3 unavailable");
        QTemporaryDir dir;const auto helper=dir.filePath("helper.py");
        QFile file(helper);QVERIFY(file.open(QIODevice::WriteOnly));
        file.write(R"PY(import json, pathlib, sys, time
marker=pathlib.Path(__file__).with_suffix('.started')
first=not marker.exists()
marker.touch()
def send(**value): print(json.dumps(value),flush=True)
send(event='catalogue',rows=[dict(id='fixture.desktop',name='Fixture')])
send(event='ready')
send(event='state',running=['fixture.desktop'],current='',launching='')
if first:
    time.sleep(.3)
    sys.exit(1)
for line in sys.stdin: pass
)PY");file.close();
        AppsController apps;apps.start(python,helper);
        QTRY_VERIFY(apps.ready());QCOMPARE(apps.rail().size(),1);
        QTRY_VERIFY(!apps.ready());QCOMPARE(apps.rail().size(),1);
        QTRY_VERIFY_WITH_TIMEOUT(apps.ready(),5000);
        QCOMPARE(apps.rail().size(),1);QVERIFY(apps.rail().first().toMap()["minimized"].toBool());
    }
    void browserUsesManagedLaunchAndReportsFailure() {
        QTemporaryDir dir;AppsController apps;apps.configure(dir.path(),"alice");
        QSignalSpy commands(&apps,&AppsController::commandRequested),errors(&apps,&AppsController::webOpenFailed);
        QVERIFY(!apps.openWebUrl(QUrl("https://example.com/login")));seed(apps);commands.clear();
        for(const auto& url:{"file:///tmp/test","http://example.com/login","https://user:secret@example.com/"})QVERIFY(!apps.openWebUrl(QUrl(url)));
        apps.launchGuard=[]{return QString("Game owns input");};QVERIFY(!apps.openWebUrl(QUrl("https://example.com/login")));
        apps.launchGuard={};QVERIFY(apps.openWebUrl(QUrl("https://example.com/login?a=1")));
        QCOMPARE(commands.size(),1);QCOMPARE(commands[0][0].toJsonObject()["command"].toString(),"open-url");
        QVERIFY(!apps.openWebUrl(QUrl("https://example.com/duplicate")));
        apps.accept({{"event","error"},{"message","Browser unavailable"}});QCOMPARE(errors.size(),1);
        QVERIFY(apps.openWebUrl(QUrl("https://example.com/retry")));
        apps.accept({{"event","foreground"},{"id","browser.desktop"},{"pid","123"}});
        apps.control(1);QCOMPARE(commands.last()[0].toJsonObject()["command"].toString(),"minimize");
        apps.accept({{"event","shell"}});QVERIFY(apps.current().isEmpty());
        apps.accept({{"event","error"},{"message","Unrelated error"}});QCOMPARE(errors.size(),1);
    }
    void setupBrowserPermissionDoesNotUnlockOrdinaryApps() {
        AppsController apps;seed(apps);QSignalSpy commands(&apps,&AppsController::commandRequested);
        apps.launchGuard=[]{return QString("Setup is active");};
        apps.webLaunchGuard=[]{return QString();};
        apps.open(0);QVERIFY(commands.isEmpty());
        QVERIFY(apps.openWebUrl(QUrl("https://example.com/login")));QCOMPARE(commands.size(),1);
        apps.accept({{"event","error"},{"message","Test complete"}});
        apps.webLaunchGuard=[]{return QString("Setup account page was closed");};
        QVERIFY(!apps.openWebUrl(QUrl("https://example.com/login")));QCOMPARE(commands.size(),1);
    }
    void browserRestartsStoppedHelperAndWaitsForReadiness() {
        AppsController apps;QSignalSpy commands(&apps,&AppsController::commandRequested),errors(&apps,&AppsController::webOpenFailed);
        apps.start("traineros-missing-test-executable","fixture");QTRY_VERIFY(apps.status().contains("stopped"));
        QVERIFY(apps.openWebUrl(QUrl("https://example.com/recovery")));QVERIFY(commands.isEmpty());
        apps.accept({{"event","ready"}});QCOMPARE(commands.size(),1);
        QCOMPARE(commands.last()[0].toJsonObject()["url"],"https://example.com/recovery");
        QTRY_COMPARE(errors.size(),1);
        QVERIFY(apps.openWebUrl(QUrl("https://example.com/retry")));
        apps.launchGuard=[]{return QString("Game started while connecting");};apps.accept({{"event","ready"}});
        QCOMPARE(commands.size(),1);QCOMPARE(errors.size(),2);
    }
    void leavingForAnotherPrimaryPreservesBrowsingModeAndFocus() {
        QTemporaryDir dir;AppsController apps;apps.configure(dir.path(),"alice");seed(apps);
        apps.select(1);apps.leave(true);QCOMPARE(apps.focusIndex(),1);
        apps.options(1);apps.menuAction(0);apps.select(0,true);
        apps.leave(true);QVERIFY(apps.railFocused());QCOMPARE(apps.focusIndex(),0);
        apps.showHidden();apps.leave(true);QVERIFY(apps.hiddenView());
        apps.leave();QVERIFY(!apps.hiddenView());QVERIFY(!apps.railFocused());
    }
    void pinnedAndRunningAreSeparateWithoutDuplicates() {
        QTemporaryDir dir;AppsController apps;apps.configure(dir.path(),"alice");seed(apps);
        apps.options(1);apps.menuAction(0); // Writer sorts after Calculator but is pinned first.
        apps.accept({{"event","state"},{"running",QJsonArray{"a.desktop","z.desktop"}},{"current",""}});
        QVERIFY(apps.hasRunningApps()); // Minimized windows still prevent a destructive session handoff.
        const auto rail=apps.rail();QCOMPARE(rail.size(),2);
        QCOMPARE(rail[0].toMap()["id"].toString(),"z.desktop");
        QVERIFY(rail[0].toMap()["railPinned"].toBool());QVERIFY(rail[0].toMap()["running"].toBool());
        QCOMPARE(rail[1].toMap()["id"].toString(),"a.desktop");QVERIFY(!rail[1].toMap()["railPinned"].toBool());
        apps.select(0,true);apps.options(0,true);apps.menuAction(0);
        QCOMPARE(apps.rail()[apps.focusIndex()].toMap()["id"].toString(),"z.desktop");
        apps.accept({{"event","state"},{"running",QJsonArray{"z.desktop"}},{"current",""}});
        QCOMPARE(apps.focusIndex(),0);QCOMPARE(apps.rail().size(),1);
    }
    void runningAppCanBeClosedFromQuickApps() {
        AppsController apps; seed(apps);
        const auto id=apps.rows().first().toMap()["id"].toString();
        apps.accept({{"event","state"},{"running",QJsonArray{id}}});
        QSignalSpy commands(&apps,&AppsController::commandRequested);
        apps.options(0,true);
        QCOMPARE(apps.menu().at(3).toMap()["action"].toString(),QString("close"));
        apps.menuAction(-1);
        QVERIFY(commands.isEmpty());
        apps.options(0,true);
        apps.menuAction(3);
        QCOMPARE(commands.count(),1);
        QCOMPARE(commands.first()[0].toJsonObject(),(QJsonObject{{"command","close"},{"id",id}}));
    }
    void favoriteCapacityBlocksNewPinsWithoutDeletingSavedFavorites() {
        QTemporaryDir dir;AppsController apps;apps.configure(dir.path(),"alice");seed(apps);
        apps.setFavoriteCapacity(1);apps.options(0);apps.menuAction(0);
        apps.options(1);apps.menuAction(0);
        QCOMPARE(apps.rail().size(),1);QVERIFY(!apps.rows()[1].toMap()["favorite"].toBool());
        QVERIFY(apps.status().contains("full"));QVERIFY(!apps.menu().isEmpty());
        apps.setFavoriteCapacity(2);apps.menuAction(0);QCOMPARE(apps.rail().size(),2);
        apps.setFavoriteCapacity(1);QCOMPARE(apps.rail().size(),1);
        QVERIFY(apps.rows()[1].toMap()["favorite"].toBool());
        AppsController reopened;reopened.configure(dir.path(),"alice");seed(reopened);
        QCOMPARE(reopened.rail().size(),2);
    }
    void runningFavoritesSurviveCapacityAndMinimizeWithoutDuplicates() {
        QTemporaryDir dir;AppsController apps;apps.configure(dir.path(),"alice");seed(apps);
        apps.options(0);apps.menuAction(0);apps.options(1);apps.menuAction(0);
        apps.setFavoriteCapacity(0);
        apps.accept({{"event","state"},{"running",QJsonArray{"a.desktop","z.desktop"}},{"current","a.desktop"}});
        QCOMPARE(apps.rail().size(),2);
        QVERIFY(!apps.rail()[0].toMap()["railPinned"].toBool());
        QVERIFY(!apps.rail()[0].toMap()["minimized"].toBool());
        QVERIFY(apps.rail()[1].toMap()["minimized"].toBool());
        apps.accept({{"event","shell"}});
        QVERIFY(apps.rail()[0].toMap()["minimized"].toBool());
        apps.setFavoriteCapacity(2);QCOMPARE(apps.rail().size(),2);
        QVERIFY(apps.rail()[0].toMap()["railPinned"].toBool());
        apps.accept({{"event","state"},{"running",QJsonArray{}},{"current",""}});
        QVERIFY(!apps.rail()[0].toMap()["running"].toBool());
    }
    void launchStateIsImmediateAndErrorsReachTheOrigin() {
        AppsController apps;seed(apps);QSignalSpy commands(&apps,&AppsController::commandRequested),errors(&apps,&AppsController::launchFailed);
        apps.open(0);apps.open(0);QCOMPARE(commands.size(),1);
        QVERIFY(apps.rows()[0].toMap()["launching"].toBool());QCOMPARE(apps.rail().size(),1);
        apps.accept({{"event","error"},{"message","Window unavailable"}});
        QCOMPARE(errors.size(),1);QVERIFY(!apps.rows()[0].toMap()["launching"].toBool());QVERIFY(apps.rail().isEmpty());
        apps.openDesktopId("a.desktop");QVERIFY(apps.rows()[0].toMap()["launching"].toBool());
        apps.accept({{"event","foreground"},{"id","a.desktop"}});
        QVERIFY(apps.rows()[0].toMap()["running"].toBool());QVERIFY(!apps.rows()[0].toMap()["launching"].toBool());
        apps.accept({{"event","controls"}});
        apps.accept({{"event","action"},{"action","home"}});
        QCOMPARE(commands.last()[0].toJsonObject()["command"].toString(),"resume");
        QVERIFY(!apps.controlsOpen());
    }
    void catalogueRefreshKeepsTheSelectedApplication() {
        AppsController apps;seed(apps);apps.select(1);
        apps.accept({{"event","catalogue"},{"rows",QJsonArray{
            QJsonObject{{"id","new.desktop"},{"name","Browser"}},
            QJsonObject{{"id","a.desktop"},{"name","Calculator"}},
            QJsonObject{{"id","z.desktop"},{"name","Writer"}}}}});
        QCOMPARE(apps.rows()[apps.focusIndex()].toMap()["id"].toString(),"z.desktop");
    }
    void unavailableFileAndCratesLaunchAreVisibleFailures() {
        AppsController apps;QSignalSpy errors(&apps,&AppsController::launchFailed);
        apps.openFile("file:///tmp/example.txt");apps.openDesktopId("example.desktop");
        QCOMPARE(errors.size(),2);QVERIFY(!apps.hasRunningApps());
    }
    void emptyQuickTrayNeverLaunchesTheUnderlyingGrid() {
        AppsController apps;seed(apps);QSignalSpy commands(&apps,&AppsController::commandRequested);
        apps.focusRail();apps.dispatch(Action::Confirm,true);apps.dispatch(Action::LocalAction,true);
        QVERIFY(commands.isEmpty());QVERIFY(apps.menu().isEmpty());
        apps.accept({{"event","state"},{"running",QJsonArray{"a.desktop","z.desktop"}},{"current",""}});
        apps.focusRail();apps.dispatch(Action::Right,true);QCOMPARE(apps.focusIndex(),1);
        apps.dispatch(Action::Confirm,true);QCOMPARE(commands.last()[0].toJsonObject()["id"],"z.desktop");
        apps.accept({{"event","state"},{"running",QJsonArray{}},{"current",""}});commands.clear();
        apps.dispatch(Action::Confirm,true);QVERIFY(commands.isEmpty());
    }
    void preferencesArePerTrainerAndSurviveReopen() {
        QTemporaryDir dir;AppsController apps;apps.configure(dir.path(),"alice");seed(apps);
        QCOMPARE(apps.rows().size(),2);QCOMPARE(apps.rows()[0].toMap()["name"].toString(),"Calculator");
        apps.options(0);apps.menuAction(0);QCOMPARE(apps.rail().size(),1);
        apps.options(0);apps.menuAction(1);QCOMPARE(apps.rows().size(),1);QVERIFY(apps.rail().isEmpty());
        AppsController reopened;reopened.configure(dir.path(),"alice");seed(reopened);
        QCOMPARE(reopened.rows().size(),1);reopened.showHidden();QCOMPARE(reopened.rows().size(),1);
        QVERIFY(reopened.rows()[0].toMap()["favorite"].toBool());
        reopened.options(0);reopened.menuAction(1);reopened.showHidden();QCOMPARE(reopened.rows().size(),2);
        reopened.configure(dir.path(),"bob");QCOMPARE(reopened.rows().size(),2);QVERIFY(reopened.rail().isEmpty());
    }
    void hiddenRunningAppRemainsReachable() {
        QTemporaryDir dir;AppsController apps;apps.configure(dir.path(),"alice");seed(apps);
        apps.options(0);apps.menuAction(1);
        apps.accept({{"event","state"},{"running",QJsonArray{"a.desktop"}},{"current",""}});
        QCOMPARE(apps.rows().size(),1);QCOMPARE(apps.rail().size(),1);
        QSignalSpy commands(&apps,&AppsController::commandRequested);
        apps.dispatch(Action::ToggleContinue);apps.dispatch(Action::Confirm);
        QCOMPARE(commands.last()[0].toJsonObject()["id"].toString(),"a.desktop");
        apps.accept({{"event","state"},{"running",QJsonArray{}},{"current",""}});
        QVERIFY(apps.rail().isEmpty());QVERIFY(!apps.railFocused());
    }
    void launchGuardAndOrdinaryCloseCommands() {
        AppsController apps;seed(apps);QSignalSpy commands(&apps,&AppsController::commandRequested);
        apps.launchGuard=[] {return QString("Game is running");};apps.open(0);QVERIFY(commands.isEmpty());
        QCOMPARE(apps.status(),"Game is running");apps.launchGuard={};apps.open(0);
        QCOMPARE(commands.last()[0].toJsonObject()["command"].toString(),"launch");
        QSignalSpy hide(&apps,&AppsController::foregroundRequested),show(&apps,&AppsController::shellRequested);
        apps.accept({{"event","foreground"},{"id","a.desktop"}});QCOMPARE(hide.size(),1);
        apps.accept({{"event","controls"}});apps.control(1);
        QCOMPARE(commands.last()[0].toJsonObject()["command"].toString(),"minimize");
        apps.accept({{"event","shell"}});QCOMPARE(show.size(),1);QVERIFY(apps.current().isEmpty());
        apps.accept({{"event","foreground"},{"id","a.desktop"}});apps.control(2);
        QCOMPARE(commands.last()[0].toJsonObject()["command"].toString(),"close");
        QVERIFY(!apps.current().isEmpty()); // A request is not confirmation of exit.
    }
    void failedPreferenceWriteDoesNotPretendSuccess() {
        AppsController apps;seed(apps);apps.options(0);apps.menuAction(1);
        QCOMPARE(apps.rows().size(),2);QVERIFY(!apps.status().isEmpty());
    }
};
QTEST_GUILESS_MAIN(AppsTests)
#include "AppsTests.moc"
