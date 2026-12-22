#include <QtTest>
#include <QFile>
#include <QCryptographicHash>
#include <QJsonDocument>
#include <QJsonArray>
#include "../sdk/qt/AvatarResource.h"
#include <QProcess>
#include <QSettings>
#include <QTcpSocket>
#include <QTemporaryDir>
#include "platform/sdk/PlatformHost.h"
#include "features/device/ControlsDashboard.h"
#include "features/trainer/AvatarAssets.h"
#include "features/trainer/TrainerController.h"
#include "features/accounts/BackendAccount.h"
using namespace trainer;
namespace {
struct Client {
    QTcpSocket socket;
    QJsonObject discovery;
    int sequence=0;
    explicit Client(const QString& path) {
        QFile file(path);if(file.open(QIODevice::ReadOnly))discovery=QJsonDocument::fromJson(file.readAll()).object();
        socket.connectToHost(QHostAddress::LocalHost,discovery["port"].toInt());
        socket.waitForConnected(2000);
    }
    void send(const QString& method,const QJsonObject& params={}) {
        socket.write(QJsonDocument(QJsonObject{{"id",QString::number(++sequence)},{"method",method},{"params",params}}).toJson(QJsonDocument::Compact)+'\n');
        socket.flush();
    }
    QJsonObject receive(int timeout=3000) {
        QElapsedTimer timer;timer.start();
        while(!socket.canReadLine()&&timer.elapsed()<timeout){QCoreApplication::processEvents();QTest::qWait(1);}
        return QJsonDocument::fromJson(socket.readLine()).object();
    }
    QJsonObject hello(const QString& app="org.test.one",int version=1) {
        send("hello",{{"protocol",version},{"token",discovery["token"]},{"app",app},{"avatarFormats",QJsonArray{"tav1"}}});return receive();
    }
};
QJsonObject context(const QString& owner="alice",const QString& game="game-a") {
    return {{"profile",owner},{"selected",QJsonObject{{"id",game}}},{"game",QJsonObject{{"state","idle"}}}};
}
struct Fixture {
    QTemporaryDir dir;
    ControlsDashboard board;
    PlatformHost host{board};
    QString endpoint=dir.filePath("endpoint.json");
    Fixture(){board.setOwner("alice");host.setContext(context());}
    bool start(){return host.start(endpoint);}
    QJsonObject widget(const QString& revision,const QString& id="hello") {
        return {{"revision",revision},{"id",id},{"title","Test widget"},{"text","Hello"}};
    }
};
QVariantMap dashboardLayout(ControlsDashboard& board) {
    const auto page=board.page();
    QVariantMap result;
    for(int p=0;p<board.pages();++p){
        board.changePage(p-board.page());
        for(const auto& value:board.widgets()){
            auto row=value.toMap();row.insert("page",p);
            result.insert(row["id"].toString(),row);
        }
    }
    board.changePage(page-board.page());
    return result;
}
}
class PlatformHostTests final: public QObject {
    Q_OBJECT
    QTemporaryDir settings_;
private slots:
    void workshopRequiresShipLaunchKey() {
        Fixture f;BackendAccount backend;f.host.setBackend(&backend);QVERIFY(f.start());
        f.host.takeShipLaunchKey=[](const QString& key){return key=="fixture-launch";};
        f.host.shipLooks=[] {QJsonArray rows;for(int i=0;i<18;++i)rows.append(QJsonObject{{"id",QString::number(i)}});return rows;};
        f.host.wearShipLook=[](const QString&,const QJsonObject&,const QString&,const QString&,auto done){done({});};
        f.host.saveShipPhoto=[](QString,QString,QByteArray,auto done){done({});};
        Client other(f.endpoint);
        const QString app="art.abysstail.octofox.ship-home";
        other.send("hello",{{"protocol",1},{"token",other.discovery["token"]},{"app","org.example.game"},{"ship_key","fixture-launch"}});
        const auto denied=other.receive()["result"].toObject()["capabilities"].toObject();
        QVERIFY(!denied.contains("ship.workshop"));QVERIFY(!denied.contains("ship.photo"));
        QVERIFY(!denied.contains("ship.dispatch"));QVERIFY(!denied.contains("ship.flight"));QVERIFY(!denied.contains("ship.service"));
        other.send("workshop.service");QCOMPARE(other.receive()["error"].toObject()["code"].toString(),QString("workshop_unavailable"));
        other.send("workshop.flight");QCOMPARE(other.receive()["error"].toObject()["code"].toString(),QString("workshop_unavailable"));
        other.send("workshop.manifest");QCOMPARE(other.receive()["error"].toObject()["code"].toString(),QString("workshop_unavailable"));
        other.send("workshop.voyage");QCOMPARE(other.receive()["error"].toObject()["code"].toString(),QString("workshop_unavailable"));
        other.send("ship.photo");QCOMPARE(other.receive()["error"].toObject()["code"].toString(),QString("permission_denied"));
        other.send("workshop.print");QCOMPARE(other.receive()["error"].toObject()["code"].toString(),QString("workshop_unavailable"));
        other.send("ship.looks",{{"profile","alice"},{"offset",0}});QVERIFY(other.receive().contains("error"));
        Client ship(f.endpoint);
        ship.send("hello",{{"protocol",1},{"token",ship.discovery["token"]},{"app",app},{"ship_key","fixture-launch"}});
        const auto granted=ship.receive()["result"].toObject()["capabilities"].toObject();
        QCOMPARE(granted["world.visit"].toInt(),1);
        ship.send("world.visit",{{"protocol",1},{"visibility","friends"},{"visit","20000000-0000-4000-8000-000000000001"}});
        QCOMPARE(ship.receive()["error"].toObject()["code"].toString(),QString("sign_in_required"));
        QCOMPARE(granted["ship.workshop"].toInt(),1);QCOMPARE(granted["ship.photo"].toInt(),1);
        QCOMPARE(granted["ship.dispatch"].toInt(),1);QCOMPARE(granted["ship.flight"].toInt(),1);QCOMPARE(granted["ship.service"].toInt(),1);
        ship.send("workshop.manifest");QCOMPARE(ship.receive()["error"].toObject()["code"].toString(),QString("sign_in_required"));
        ship.send("workshop.voyage");QCOMPARE(ship.receive()["error"].toObject()["code"].toString(),QString("sign_in_required"));
        QJsonObject photo{{"profile","other"},{"capture",QString(32,'a')},{"jpeg","/9j/"}};
        ship.send("ship.photo",photo);QCOMPARE(ship.receive()["error"].toObject()["code"].toString(),QString("profile_changed"));
        photo["profile"]="alice";ship.send("ship.photo",photo);QVERIFY(ship.receive()["result"].toObject()["saved"].toBool());
        ship.send("ship.looks",{{"profile","alice"},{"offset",0}});
        const auto page=ship.receive()["result"].toObject();QCOMPARE(page["items"].toArray().size(),16);
        ship.send("ship.looks",{{"profile","alice"},{"offset",page["next"]}});
        QCOMPARE(ship.receive()["result"].toObject()["items"].toArray().size(),2);
        ship.send("ship.wear",{{"profile","someone_else"},{"id","current"},{"recipe",QJsonObject{}}});
        QCOMPARE(ship.receive()["error"].toObject()["code"].toString(),QString("profile_changed"));
        ship.send("workshop.play");QCOMPARE(ship.receive()["error"].toObject()["code"].toString(),QString("sign_in_required"));
    }
    void legacyAvatarIsTransientAndRemovedOnRevocation() {
#ifdef Q_OS_LINUX
        Fixture f;const QByteArray bytes("glTF SDK compatibility fixture");
        const auto file=f.dir.filePath("avatar.tav");QVERIFY(AvatarResource::write(file,bytes));
        const QJsonObject descriptor{{"schema",1},{"format","tav1"},{"glb",file},{"preview",file},
            {"sha256",QString::fromLatin1(QCryptographicHash::hash(bytes,QCryptographicHash::Sha256).toHex())}};
        f.host.setAvatar(descriptor,true);QVERIFY(f.start());Client c(f.endpoint);
        c.send("hello",{{"protocol",1},{"token",c.discovery["token"]},{"app","org.test.legacy"}});
        QVERIFY(c.receive().contains("result"));c.send("avatar.get");
        const auto result=c.receive()["result"].toObject()["avatar"].toObject();
        QCOMPARE(result["format"],"glb");const auto path=result["glb"].toString();
        QVERIFY(path.startsWith("/dev/shm/trainer-avatar-sdk-"));
        QVERIFY(QFileInfo(path).isSymLink());
        QFile raw(path);QVERIFY(raw.open(QIODevice::ReadOnly));QCOMPARE(raw.readAll(),bytes);raw.close();
        QVERIFY(raw.open(QIODevice::ReadWrite|QIODevice::Unbuffered));QCOMPARE(raw.write("x"),qint64(-1));raw.close();
        QVERIFY(!(QFile::permissions(path)&(QFile::ReadGroup|QFile::ReadOther)));
        f.host.setContext(context("bob"));c.receive();QVERIFY(!QFile::exists(path));
#else
        QSKIP("Legacy no-disk compatibility is Linux-only; other hosts use tav1 SDK");
#endif
    }
    void homeOnlyAppsCannotPopulateStartAndOtherAppsRemainAvailable() {
        Fixture f;bool restricted=false;
        f.host.permitsStartWidgets=[&](const QString& app){return !restricted||app!="home-companion";};
        QVERIFY(f.start());Client client(f.endpoint);auto hello=client.hello("home-companion")["result"].toObject();
        const auto revision=hello["context"].toObject().value("revision");
        client.send("widget.put",f.widget(revision.toString(),"pet"));QVERIFY(client.receive().contains("result"));
        restricted=true;f.host.refreshWidgetPolicy();
        for(const auto& row:f.board.available())QVERIFY(!row.toMap()["id"].toString().contains("home-companion"));
        for(const auto& row:f.board.widgets())QVERIFY(!row.toMap()["id"].toString().contains("home-companion"));
        client.send("widget.put",f.widget(revision.toString(),"pet"));QCOMPARE(client.receive()["error"].toObject()["code"],"home_only_app");
        Client timer(f.endpoint);auto timerHello=timer.hello("session-timer")["result"].toObject();
        QCOMPARE(timerHello["capabilities"].toObject()["ui.start.widget"].toInt(),1);
        timer.send("widget.put",f.widget(revision.toString(),"timer"));QVERIFY(timer.receive().contains("result"));
        Fixture initial;initial.host.permitsStartWidgets=[](const QString&){return false;};QVERIFY(initial.start());
        Client homeOnly(initial.endpoint);
        QVERIFY(!homeOnly.hello("home-companion")["result"].toObject()["capabilities"].toObject().contains("ui.start.widget"));
    }
    void installedHomeSelectionRequiresBoundCapabilityAndCurrentProfile() {
        Fixture f;QVERIFY(f.start());Client unbound(f.endpoint);
        QVERIFY(!unbound.hello()["result"].toObject()["capabilities"].toObject().contains("ui.home.widget"));
        unbound.send("home.widget.select",{{"id","pet"}});QCOMPARE(unbound.receive()["error"].toObject()["code"],"unsupported_method");
        QString selected;f.host.selectHomeWidget=[&](const QString& app,const QString& id)->QString{
            if(app!="home-companion" || id!="pet")return "widget_unavailable";
            selected=id;return {};
        };
        Client client(f.endpoint);const auto hello=client.hello("home-companion")["result"].toObject();
        QCOMPARE(hello["capabilities"].toObject()["ui.home.widget"].toInt(),1);
        const auto revision=hello["context"].toObject().value("revision");
        client.send("home.widget.select",{{"id","pet"},{"revision","0"}});
        QCOMPARE(client.receive()["error"].toObject()["code"],"stale_context");QVERIFY(selected.isEmpty());
        client.send("home.widget.select",{{"id","missing"},{"revision",revision}});
        QCOMPARE(client.receive()["error"].toObject()["code"],"widget_unavailable");
        client.send("home.widget.select",{{"id","pet"},{"revision",revision}});
        QCOMPARE(client.receive()["result"].toObject()["id"],"pet");QCOMPARE(selected,"pet");
        f.host.setContext(context({}));Client guest(f.endpoint);guest.hello("guest");
        guest.send("home.widget.select",{{"id","pet"},{"revision",revision}});
        QCOMPARE(guest.receive()["error"].toObject()["code"],"no_profile");
    }
    void initTestCase(){
        QCoreApplication::setOrganizationName("TrainerSdkTests");QCoreApplication::setApplicationName("Host");
        QSettings::setDefaultFormat(QSettings::IniFormat);QSettings::setPath(QSettings::IniFormat,QSettings::UserScope,settings_.path());
    }
    void init(){QSettings().clear();}
    void backendGameFacadeUsesRealSdkSocketAndHidesCredentials() {
        QStandardPaths::setTestModeEnabled(true);
        QList<QJsonObject> bodies;QList<QByteArray> credentials;QString trophyPath;
        BackendAccount backend;
        backend.setServices({[&](QByteArray,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
            if(path=="/v1/auth/refresh")done(200,{{"player_id","11111111-1111-4111-8111-111111111111"},
                {"session_id","22222222-2222-4222-8222-222222222222"},{"fluxer_subject","12345"},
                {"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},
                {"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}});
            else if(path.startsWith("/v1/me/game-trophies?")){trophyPath=path;credentials<<auth;done(200,{{"items",QJsonArray{}}});}
            else if(path=="/v1/play/grants") {credentials<<auth;done(200,{{"grant_token",QString(43,'g')},{"ruleset",QJsonObject{{"id","test.v1"}}},
                {"trust","peer_confirmed"},{"expires_at",QDateTime::currentDateTimeUtc().addSecs(7200).toString(Qt::ISODateWithMs)}});}
            else {bodies<<body;credentials<<auth;done(200,{{"receipt_id","test-receipt"}});}
        },[](QString,auto done){done(true,QJsonDocument(QJsonObject{{"refresh_token",QString(43,'r')}}).toJson());},
          [](QString,QByteArray,auto done){done(true);},{}});
        backend.configure("play-test-"+QUuid::createUuid().toString());
        QCOMPARE(backend.snapshot()["state"].toString(),"signed_in");
        Fixture f;f.host.setBackend(&backend);auto ctx=context();ctx["account"]=backend.snapshot();f.host.setContext(ctx);QVERIFY(f.start());
        Client c(f.endpoint);QCOMPARE(c.hello()["result"].toObject()["capabilities"].toObject()["play.scorecards"].toInt(),1);
        c.send("trophies.list",{{"limit",1}});QVERIFY(c.receive()["result"].toObject()["items"].isArray());
        QVERIFY(trophyPath.contains("game=org.test.one"));QVERIFY(trophyPath.contains("limit=1"));
        QCOMPARE(credentials.last(),QByteArray(43,'a'));
        c.send("trophies.list",{{"game","another.game"}});QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"invalid_page");
        c.send("trophies.collection",{});QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"permission_denied");
        c.send("play.open",{{"ruleset_id","test.v1"}});auto opened=c.receive();
        QVERIFY(opened.contains("result"));QVERIFY(!QJsonDocument(opened).toJson().contains("token"));
        QCOMPARE(credentials.last(),QByteArray(43,'a'));
        const auto operation=QUuid::createUuid().toString(QUuid::WithoutBraces);
        c.send("play.create",{{"operation_id",operation},{"payload",QJsonObject{{"mode","individual"}}}});
        QCOMPARE(c.receive()["result"].toObject()["receipt_id"].toString(),"test-receipt");
        QCOMPARE(credentials.last(),QByteArray(43,'g'));QCOMPARE(bodies.last()["operation_id"].toString(),operation);
        f.host.setContext(context("bob"));QCOMPARE(c.receive()["event"].toString(),"context.revoked");
        QCOMPARE(bodies.last()["action"].toString(),"revoke");
    }
    void shipCounterReadsDoNotBlockEachOther() {
        QStandardPaths::setTestModeEnabled(true);
        const QString player="11111111-1111-4111-8111-111111111111";
        BackendAccount backend;
        QHash<QString,BackendAccount::Reply> waiting;
        backend.setServices({[&](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
            if(path=="/v1/auth/refresh")done(200,{{"player_id",player},{"session_id","22222222-2222-4222-8222-222222222222"},
                {"fluxer_subject","12345"},{"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},
                {"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}});
            else if(path=="/v1/me/workshop" || path=="/v1/bazaar-worlds/festival/store" || path=="/v1/me/dispatch"){
                QCOMPARE(method,QByteArray("GET"));QVERIFY(body.isEmpty());QVERIFY(!waiting.contains(path));
                QCOMPARE(auth,QByteArray(43,'a'));waiting.insert(path,std::move(done));
            }
            else done(503,{});
        },[](QString,auto done){done(true,QJsonDocument(QJsonObject{{"refresh_token",QString(43,'r')}}).toJson());},
        [](QString,QByteArray,auto done){done(true);},{}});
        backend.configure("bazaar-sdk-"+QUuid::createUuid().toString());
        Fixture f;f.host.setBackend(&backend);auto ctx=context();ctx["account"]=backend.snapshot();f.host.setContext(ctx);QVERIFY(f.start());
        f.host.takeShipLaunchKey=[](const QString& key){return key=="fixture-launch";};
        Client ship(f.endpoint);
        ship.send("hello",{{"protocol",1},{"token",ship.discovery["token"]},{"app","art.abysstail.octofox.ship-home"},{"ship_key","fixture-launch"}});
        QCOMPARE(ship.receive()["result"].toObject()["capabilities"].toObject()["ship.workshop"].toInt(),1);
        for(bool storeFirst:{true,false}){
            ship.send(storeFirst?"bazaar.store":"workshop.get");
            ship.send(storeFirst?"workshop.get":"bazaar.store");
            ship.send("workshop.manifest",{{"expected_player_id",player}});
            QTRY_COMPARE(waiting.size(),3);
            ship.send("bazaar.store");
            QCOMPARE(ship.receive()["error"].toObject()["code"].toString(),"service_busy");
            for(const auto &path:waiting.keys()){
                waiting.take(path)(200,{{"player_id",player}});
                QCOMPARE(ship.receive()["result"].toObject()["player_id"].toString(),player);
            }
        }
    }
    void bazaarReadsNeverAuthorizeWritesOrExposeCredentials() {
        QStandardPaths::setTestModeEnabled(true);
        const QString player="11111111-1111-4111-8111-111111111111";
        QStringList paths;BackendAccount backend;QJsonObject visitBody;
        backend.setServices({[&](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
            if(path=="/v1/world-sessions/visit") {
                QCOMPARE(method,QByteArray("POST"));QCOMPARE(auth,QByteArray(43,'a'));
                visitBody=body;done(200,{{"player_id",player},{"members",QJsonArray{}}});return;
            }
            if(path=="/v1/auth/refresh")done(200,{{"player_id",player},{"session_id","22222222-2222-4222-8222-222222222222"},
                {"fluxer_subject","12345"},{"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},
                {"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}});
            else if((path.startsWith("/v1/bazaar-")||path.startsWith("/v1/me/bazaar-"))){QCOMPARE(method,QByteArray("GET"));QCOMPARE(auth,QByteArray(43,'a'));paths<<path;done(200,{{"player_id",player},{"places",QJsonArray{}}});}
            else done(503,{});
        },[](QString,auto done){done(true,QJsonDocument(QJsonObject{{"refresh_token",QString(43,'r')}}).toJson());},
        [](QString,QByteArray,auto done){done(true);},{}});
        backend.configure("bazaar-sdk-"+QUuid::createUuid().toString());
        Fixture f;f.host.setBackend(&backend);auto ctx=context();ctx["account"]=backend.snapshot();f.host.setContext(ctx);QVERIFY(f.start());
        Client c(f.endpoint);QCOMPARE(c.hello("org.traineros.bazaar.services")["result"].toObject()["capabilities"].toObject()["bazaar.read"].toInt(),1);
        f.host.worldFriends=[] {return QJsonArray{"1234567"};};
        QJsonObject visit{{"protocol",1},{"world","bazaar.festival"},{"visit",player},{"friends",QJsonArray{"7654321"}}};
        visit["visibility"]="friends";
        c.send("world.visit",visit);auto response=c.receive();
        QVERIFY(response.contains("result"));QCOMPARE(visitBody["friends"].toArray(),QJsonArray{"1234567"});
        QVERIFY(!QJsonDocument(response).toJson().contains("1234567"));
        visit["visibility"]="public";
        c.send("world.visit",visit);QVERIFY(c.receive().contains("result"));QVERIFY(!visitBody.contains("friends"));
        c.send("bazaar.world");auto result=c.receive();QCOMPARE(result["result"].toObject()["player_id"].toString(),player);
        QVERIFY(!QJsonDocument(result).toJson().contains("token"));QCOMPARE(paths.last(),"/v1/bazaar-worlds/festival");
        QVERIFY(!result["result"].toObject()["checkout_pending"].toBool());
        c.send("bazaar.checkout",{{"action","resolve"}});
        QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"no_pending_checkout");
        c.send("bazaar.checkout",{{"action","rent"},{"slot",2},{"price",150},{"species","Frog"},{"seller_price",100},{"revision","2"}});
        QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"market_closed");
        QVERIFY(backend.marketReview().isEmpty());
        c.send("bazaar.own_listings",{{"after",player}});QVERIFY(c.receive().contains("result"));
        QCOMPARE(paths.last(),"/v1/me/bazaar-listings?after="+player);
        const auto count=paths.size();
        for(const auto method:{"bazaar.buy","bazaar.hire","bazaar.rent"}) {
            c.send(method,{{"expected_price",100}});QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"unsupported_bazaar_read");
        }
        c.send("bazaar.world",{{"url","https://example.test"}});QVERIFY(c.receive().contains("error"));QCOMPARE(paths.size(),count);
        f.host.setContext(context("bob"));QCOMPARE(c.receive()["event"].toString(),"context.revoked");
    }
    void discoveryAndExclusiveEndpoint(){
        Fixture f;QVERIFY(f.start());
        ControlsDashboard other;PlatformHost duplicate(other);QString error;
        QVERIFY(!duplicate.start(f.endpoint,&error));QVERIFY(!error.isEmpty());QVERIFY(QFile::exists(f.endpoint));
        Client client(f.endpoint);auto result=client.hello()["result"].toObject();
        QCOMPARE(result["protocol"].toInt(),1);QVERIFY(result["capabilities"].toObject().contains("context"));
        QVERIFY(!result["capabilities"].toObject().contains("wallet"));
        client.send("wallet.credit",{{"amount",50}});QCOMPARE(client.receive()["error"].toObject()["code"].toString(),"unsupported_method");
        f.host.stop();QVERIFY(!QFile::exists(f.endpoint));
    }
    void localAvatarSubscriptionAndRevocation(){
        Fixture f;f.host.setAvatar({},true);QVERIFY(f.start());Client c(f.endpoint);
        QCOMPARE(c.hello()["result"].toObject()["capabilities"].toObject()["avatar.local"].toInt(),1);
        c.send("avatar.subscribe");QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"avatar_not_ready");
        QJsonObject avatar{{"schema",1},{"revision","one"},{"glb","/console/cache/one.glb"},{"profile","alice"}};
        f.host.setAvatar(avatar,true);QCOMPARE(c.receive()["avatar"].toObject(),avatar);
        c.send("avatar.get");QCOMPARE(c.receive()["result"].toObject()["avatar"].toObject(),avatar);
        c.send("avatar.set",{{"hair","bob"}});QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"unsupported_method");
        f.host.setContext(context("bob"));QCOMPARE(c.receive()["event"].toString(),"context.revoked");
        Client b(f.endpoint);b.hello("org.test.bob");b.send("avatar.get");QCOMPARE(b.receive()["error"].toObject()["code"].toString(),"avatar_not_ready");
        f.host.setAvatar({},false);b.send("avatar.get");QCOMPARE(b.receive()["error"].toObject()["code"].toString(),"unsupported_method");
    }
    void savedLookReachesSubscribedGameWithoutIdentityChange(){
        if(!AvatarAssets::available())QSKIP("Local pack required");
        TrainerProfile profile;profile.id="alice";profile.name="Alice";profile.avatar=AvatarAssets::defaults();profile.createdAt=QDateTime::currentDateTimeUtc();
        MockTrainerRepository repository(profile);TrainerController trainer(repository);Fixture f;
        QObject::connect(&trainer,&TrainerController::changed,&f.host,[&]{auto avatar=trainer.avatarDescriptor();if(!avatar.isEmpty()){avatar["profile"]="alice";f.host.setAvatar(avatar,true);}});
        QTRY_VERIFY_WITH_TIMEOUT(!trainer.avatarDescriptor().isEmpty(),30000);
        QVERIFY(f.start());Client client(f.endpoint);client.hello();client.send("avatar.subscribe");client.receive();
        auto look=AvatarAssets::defaults();look["hair"]="bob";look["shirtColor"]="#234f43";look["top"]="polo-sleeveless";look["bottom"]="pleated-skirt";look["socks"]="crew-socks";look["shoes"]="golf-shoes-sport";look["headwear"]="golf-visor";
        QVERIFY(trainer.applyAppearance(look));
        QTRY_COMPARE_WITH_TIMEOUT(trainer.avatarDescriptor()["appearance"].toObject(),look,30000);
        const auto event=client.receive();QCOMPARE(event["event"].toString(),"avatar.changed");
        QCOMPARE(event["avatar"].toObject()["appearance"].toObject(),look);
        QCOMPARE(event["avatar"].toObject()["profile"].toString(),"alice");
        client.send("context.get");QVERIFY(!client.receive().contains("error"));
    }
    void accountIdentityChangeRevokesOldClient(){
        Fixture f;auto initial=context();initial["account"]=QJsonObject{{"state","signed_out"},{"player_id",""}};f.host.setContext(initial);
        QVERIFY(f.start());Client client(f.endpoint);QCOMPARE(client.hello()["result"].toObject()["capabilities"].toObject()["account.identity"].toInt(),1);
        client.send("account.get");QCOMPARE(client.receive()["result"].toObject()["account"].toObject()["state"].toString(),"signed_out");
        initial["account"]=QJsonObject{{"state","signed_in"},{"player_id","server-player"}};f.host.setContext(initial);
        QCOMPARE(client.receive()["reason"].toString(),"account_changed");
        Client next(f.endpoint);next.hello();next.send("account.get");
        QCOMPARE(next.receive()["result"].toObject()["account"].toObject()["player_id"].toString(),"server-player");
        next.send("account.token");QCOMPARE(next.receive()["error"].toObject()["code"].toString(),"unsupported_method");
    }
    void asynchronousAvatarRecipes(){
        if(!AvatarAssets::available())QSKIP("Local pack required");
        Fixture f;auto own=AvatarAssets::resolve(AvatarAssets::defaults(),{},f.dir.filePath("own"));
        own["profile"]="alice";f.host.setAvatar(own,true);QVERIFY(f.start());
        Client c(f.endpoint);c.hello();
        const auto recipe=own["recipe"].toObject();
        c.send("avatar.resolve",{{"recipe",recipe}});
        c.send("avatar.resolve",{{"recipe",recipe}});
        QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"avatar_busy");
        c.send("context.get");
        QCOMPARE(c.receive()["result"].toObject()["context"].toObject()["profile"].toString(),"alice");
        const auto result=c.receive(30000)["result"].toObject()["avatar"].toObject();
        QCOMPARE(result["sha256"],own["sha256"]);QVERIFY(!result.contains("profile"));
        const auto path=result["glb"].toString();QVERIFY(QFile::exists(path));
        c.send("avatar.get");QCOMPARE(c.receive()["result"].toObject()["avatar"].toObject()["revision"],own["revision"]);
        auto bad=recipe;bad["packRevision"]="unknown";c.send("avatar.resolve",{{"recipe",bad}});
        QCOMPARE(c.receive()["error"].toObject()["code"].toString(),"avatar_pack_mismatch");
        f.host.setContext(context("bob"));QCOMPARE(c.receive()["event"].toString(),"context.revoked");
        QTRY_VERIFY(!QFile::exists(path));
    }
    void realGodotAvatarConsumer(){
        const auto godot=qEnvironmentVariable("TRAINER_AVATAR_GODOT");
        if(godot.isEmpty()||!AvatarAssets::available())QSKIP("External Godot and local pack required");
        Fixture f;auto appearance=AvatarAssets::defaults();
        appearance["eyes"]="rogue-feminine";
        auto avatar=AvatarAssets::resolve(appearance,{},f.dir.filePath("cache"));
        QVERIFY(!avatar.contains("error"));avatar["profile"]="alice";
        f.host.setAvatar(avatar,true);QVERIFY(f.start());
        QProcess child;auto env=QProcessEnvironment::systemEnvironment();env.insert("TRAINEROS_SDK_ENDPOINT",f.endpoint);child.setProcessEnvironment(env);
        // Optional external consumer exercises the same real host/pack/lifecycle.
        const auto project=qEnvironmentVariable("TRAINER_AVATAR_CONSUMER_PROJECT",QString::fromUtf8(SDK_SOURCE)+"/sdk/godot");
        const auto script=qEnvironmentVariable("TRAINER_AVATAR_CONSUMER_SCRIPT","client_probe.gd");
        QStringList args{"--path",project,"--script",script};
        if(!qEnvironmentVariableIsSet("TRAINER_AVATAR_CONSUMER_RENDER"))args.prepend("--headless");
        else args<<"--rendering-method"<<"gl_compatibility";
        // Render consumers capture several real frames before acknowledging.
        // Keep headless protocol timing separate from cold GPU/shader startup.
        const int consumerTimeout=qEnvironmentVariableIsSet("TRAINER_AVATAR_CONSUMER_RENDER")?60000:30000;
        child.start(godot,args);
        QVERIFY(child.waitForStarted());QByteArray output;
        QTRY_VERIFY_WITH_TIMEOUT((output+=child.readAllStandardOutput()).contains("AVATAR_RECEIVED 1"),consumerTimeout);
        appearance["hair"]="bob";appearance["eyes"]="innocent-base";
        appearance["skinColor"]="#614132";appearance["eyeColor"]="#547d9a";
        avatar=AvatarAssets::resolve(appearance,{},f.dir.filePath("cache"));avatar["profile"]="alice";f.host.setAvatar(avatar,true);
        QTRY_VERIFY_WITH_TIMEOUT((output+=child.readAllStandardOutput()).contains("AVATAR_RECEIVED 2"),consumerTimeout);
        f.host.setContext(context("bob"));QTRY_COMPARE_WITH_TIMEOUT(child.state(),QProcess::NotRunning,10000);
        output+=child.readAllStandardOutput();const auto errors=child.readAllStandardError();
        QVERIFY2(child.exitCode()==0,errors.constData());QVERIFY2(!errors.contains("ERROR"),errors.constData());QVERIFY(output.contains("AVATAR_REVOKED"));
    }
    void authVersionAndMalformedInput(){
        Fixture f;QVERIFY(f.start());
        Client bad(f.endpoint);bad.send("hello",{{"protocol",1},{"app","org.bad"},{"token","wrong"}});
        QCOMPARE(bad.receive()["error"].toObject()["code"].toString(),"unauthorized");
        Client future(f.endpoint);QCOMPARE(future.hello("org.future",2)["error"].toObject()["code"].toString(),"unsupported_version");
        Client oversized(f.endpoint);oversized.socket.write(QByteArray(65537,'x'));oversized.socket.flush();
        QTRY_COMPARE(oversized.socket.state(),QAbstractSocket::UnconnectedState);
        Client malformed(f.endpoint);malformed.socket.write("not json\n");malformed.socket.flush();
        QTRY_COMPARE(malformed.socket.state(),QAbstractSocket::UnconnectedState);
        QVERIFY(f.board.available().isEmpty());
    }
    void widgetActivationAndCrashCleanup(){
        Fixture f;QVERIFY(f.start());Client c(f.endpoint);
        const auto revision=c.hello()["result"].toObject()["context"].toObject()["revision"].toString();
        c.send("widget.put",f.widget(revision));QVERIFY(c.receive().contains("result"));
        QCOMPARE(f.board.available().size(),1);
        const QString key="sdk:org.test.one:hello";
        QSignalSpy builtin(&f.board,&ControlsDashboard::actionRequested);
        f.board.edit();f.board.pick();f.board.restore(key);f.board.edit();
        f.board.activate(key);
        QCOMPARE(c.receive()["event"].toString(),"widget.activated");QVERIFY(builtin.isEmpty());
        f.board.edit();f.board.activate(key);QVERIFY(f.board.moving());
        c.socket.abort();QTRY_VERIFY(f.board.available().isEmpty());
        QTRY_VERIFY(!f.board.moving());f.board.back();
        for(const auto& row:f.board.widgets())QVERIFY(row.toMap()["id"]!=key);
    }
    void namespaceAndStaleContext(){
        Fixture f;QVERIFY(f.start());Client a(f.endpoint),b(f.endpoint);
        const auto revision=a.hello()["result"].toObject()["context"].toObject()["revision"].toString();
        QVERIFY(b.hello("org.test.two").contains("result"));
        Client duplicate(f.endpoint);QCOMPARE(duplicate.hello()["error"].toObject()["code"].toString(),"app_in_use");
        a.send("widget.put",f.widget(revision));QVERIFY(a.receive().contains("result"));
        b.send("widget.remove",{{"id","hello"}});QVERIFY(b.receive().contains("result"));QCOMPARE(f.board.available().size(),1);
        f.host.setContext(context("alice","game-b"));
        a.send("widget.put",f.widget(revision));QCOMPARE(a.receive()["error"].toObject()["code"].toString(),"stale_context");
        b.send("context.get");const auto current=b.receive()["result"].toObject()["context"].toObject()["revision"].toString();
        b.send("widget.put",f.widget(current));QVERIFY(b.receive().contains("result"));
        f.board.setOwner("bob");f.host.setContext(context("bob"));QTRY_VERIFY(f.board.available().isEmpty());
        const auto bobKey="controls/v1/"+QString::fromLatin1(QCryptographicHash::hash("bob",QCryptographicHash::Sha256).toHex())+"/extensions";
        QVERIFY(QSettings().value(bobKey).toMap().isEmpty());
        QCOMPARE(a.receive()["event"].toString(),"context.revoked");
    }
    void pipelinedFramesAreNotOneOversizedMessage(){
        Fixture f;QVERIFY(f.start());Client c(f.endpoint);QVERIFY(c.hello().contains("result"));
        c.send("context.get",{{"padding",QString(40000,'x')}});
        c.send("context.get",{{"padding",QString(40000,'x')}});
        QVERIFY(c.receive().contains("result"));QVERIFY(c.receive().contains("result"));
    }
    void subscribeUnsubscribeAndNoProfile(){
        Fixture f;QVERIFY(f.start());Client c(f.endpoint);QVERIFY(c.hello().contains("result"));
        c.send("context.subscribe");QVERIFY(c.receive().contains("result"));
        f.host.setContext(context("alice","game-b"));QCOMPARE(c.receive()["event"].toString(),"context.changed");
        f.host.notifyLifecycle("wake");QCOMPARE(c.receive()["name"].toString(),"wake");
        c.send("context.unsubscribe");QVERIFY(c.receive().contains("result"));
        f.host.setContext(context("alice","game-c"));c.send("context.get");
        QCOMPARE(c.receive()["result"].toObject()["context"].toObject()["selected"].toObject()["id"].toString(),"game-c");
        f.host.setContext(context(""));Client empty(f.endpoint);
        const auto rev=empty.hello()["result"].toObject()["context"].toObject()["revision"].toString();
        empty.send("widget.put",f.widget(rev));QCOMPARE(empty.receive()["error"].toObject()["code"].toString(),"no_profile");
    }
    void layoutSurvivesReconnectWithoutChangingBuiltins(){
        Fixture f;QVERIFY(f.start());Client c(f.endpoint);const auto rev=c.hello()["result"].toObject()["context"].toObject()["revision"].toString();
        const auto builtins=dashboardLayout(f.board);
        c.send("widget.put",f.widget(rev));c.receive();f.board.edit();f.board.pick();f.board.restore("sdk:org.test.one:hello");f.board.edit();
        const auto withExtension=dashboardLayout(f.board);
        QVERIFY(withExtension.contains("sdk:org.test.one:hello"));
        c.socket.abort();QTRY_COMPARE(dashboardLayout(f.board),builtins);
        Client again(f.endpoint);QVERIFY(again.hello().contains("result"));again.send("widget.put",f.widget(rev));again.receive();
        QCOMPARE(dashboardLayout(f.board),withExtension);QVERIFY(f.board.available().isEmpty());
        ControlsDashboard reopened;reopened.setOwner("alice");QCOMPARE(dashboardLayout(reopened),builtins);
    }
    void realPythonProcess(){
        Fixture f;QVERIFY(f.start());QProcess child;
        child.start(QString::fromUtf8(SDK_PYTHON),{QString::fromUtf8(SDK_SOURCE)+"/tests/PlatformSdkClientProbe.py",f.endpoint});
        QVERIFY(child.waitForStarted());
        QTRY_COMPARE_WITH_TIMEOUT(f.board.available().size(),1,10000);
        f.board.edit();f.board.pick();f.board.restore("sdk:org.test.process:hello");f.board.edit();f.board.activate("sdk:org.test.process:hello");
        QTRY_COMPARE(dashboardLayout(f.board)["sdk:org.test.process:hello"].toMap()["text"].toString(),"Callback received");
        f.host.setContext(context("alice","game-b"));
        QByteArray output;
        QTRY_VERIFY_WITH_TIMEOUT((output+=child.readAllStandardOutput()).contains("changed"),10000);
        f.host.setContext(context("bob"));
        QTRY_COMPARE_WITH_TIMEOUT(child.state(),QProcess::NotRunning,10000);
        output+=child.readAllStandardOutput();
        QVERIFY2(child.exitCode()==0,child.readAllStandardError().constData());
        QVERIFY(output.contains("activated"));QVERIFY(output.contains("revoked"));QVERIFY(f.board.available().isEmpty());
    }
};
QTEST_GUILESS_MAIN(PlatformHostTests)
#include "PlatformHostTests.moc"
