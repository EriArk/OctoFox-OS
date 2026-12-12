#include <QtTest>
#include <QTcpSocket>
#include <QJsonDocument>
#include <QJsonArray>
#include <QStandardPaths>
#include <QUuid>
#include "features/accounts/BackendAccount.h"
#include "platform/storage/KeychainRequest.h"
#include "features/trainer/AvatarAssets.h"
#include <QThread>
#include "fixtures/BazaarCommerceFixture.h"
using namespace trainer;
namespace {
const QString Player="11111111-1111-4111-8111-111111111111", Attempt="22222222-2222-4222-8222-222222222222";
QJsonObject credentials() {
    return {{"player_id",Player},{"session_id","33333333-3333-4333-8333-333333333333"},
        {"fluxer_subject","12345"},{"access_token",QString(43,'a')},{"refresh_token",QString(43,'r')},
        {"expires_at",QDateTime::currentDateTimeUtc().addSecs(900).toString(Qt::ISODateWithMs)}};
}
struct Harness {
    bool shopEnabled=false,failCommerce=false;
    QJsonObject shopValue,purchaseBody,prizeValue,prizeBody;
    bool deferLoot=false;BackendAccount::Reply pendingLoot;QByteArray lootAuth;
    bool deferPrizes=false;BackendAccount::Reply pendingPrizes;
    BackendAccount::Reply pendingPurchase;
    BackendAccount::Reply pendingOutfit;
    QJsonObject outfitBody;
    QHash<QString,QByteArray> commerceDisk;
    bool progressionOk=false,deferProgression=false;
    QJsonObject progress;
    BackendAccount::Reply pendingProgression;
    QHash<QString,QByteArray> disk;
    QUrl returnUri,browser;
    QList<QString> calls;
    QJsonObject claim;
    QList<QJsonObject> refreshRequests;
    bool deferRefresh=false;BackendAccount::Reply pendingRefresh;
    int refreshStatus=200;
    QJsonObject publicProfile{{"player_id",Player},{"display_name","Ren"}};
    bool deferProfile=false;BackendAccount::Reply pendingProfile;
    bool failStorage=false,loseRefresh=false,deferClaim=false,rejectDeleteOnce=false;
    BackendAccount::Reply pending;
    BackendAccount::Reply pendingGrant;
    bool deferGrant=false;
    bool deferAvatar=false;
    BackendAccount::Reply pendingAvatar;
    QList<QJsonObject> avatars;
    QList<QByteArray> playAuth;
    QList<QJsonObject> playBodies;
    QJsonObject grant() {return {{"grant_token",QString(43,'g')},{"ruleset",QJsonObject{{"id","test.v1"}}},{"trust","peer_confirmed"},
        {"expires_at",QDateTime::currentDateTimeUtc().addSecs(7200).toString(Qt::ISODateWithMs)}};}
    BackendAccount::Services services() {
        return {
            [this](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
                calls<<path;
                if(path=="/v1/auth/login-attempts") {
                    returnUri=QUrl(body["return_uri"].toString());
                    done(201,{{"attempt_id",Attempt},{"authorization_url","https://traineros-api.abysstail.art/v1/auth/fluxer/start?attempt_id="+Attempt}});
                } else if(path.endsWith("/claim")) {
                    claim=body;if(deferClaim)pending=std::move(done);else done(200,credentials());
                } else if(path=="/v1/auth/refresh") {
                    refreshRequests<<body;
                    bool durable=false;for(const auto& bytes:disk){const auto saved=QJsonDocument::fromJson(bytes).object();durable|=saved["pending"].toBool()&&saved["version"]==2&&saved["refresh_token"]==body["refresh_token"]&&saved["recovery_proof"]==body["recovery_proof"]&&body["recovery_proof"].toString().size()==43;}
                    if(!durable){done(500,{});return;}
                    if(deferRefresh){pendingRefresh=std::move(done);return;}
                    done(loseRefresh?0:refreshStatus,loseRefresh?QJsonObject():credentials());
                } else if(path=="/v1/me/profile") {
                    if(deferProfile)pendingProfile=std::move(done);else done(200,publicProfile);
                } else if(path=="/v1/me/progression" || path.startsWith("/v1/me/progression/ra/")) {
                    Q_ASSERT(auth==QByteArray(43,'a'));
                    if(deferProgression)pendingProgression=std::move(done);else done(progressionOk?200:503,progress);
                } else if(path.startsWith("/v1/me/prizes")) {prizeBody=body;if(deferPrizes)pendingPrizes=done;else done(prizeValue.isEmpty()?503:200,prizeValue);
                } else if(path.startsWith("/v1/me/loot")) {lootAuth=auth;if(deferLoot)pendingLoot=std::move(done);else done(200,{{"player_id",Player}});
                } else if(path=="/v1/me/inventory"||path.startsWith("/v1/me/purchases/")) {done(shopEnabled?200:503,shopValue);}
                else if(path=="/v1/me/purchases") {purchaseBody=body;pendingPurchase=std::move(done);}
                else if(path=="/v1/me/inventory/appearance") {shopValue["equipped"]=body["offer_id"];shopValue["revision"]=QString::number(shopValue["revision"].toString().toInt()+1);done(200,shopValue);}
                else if(path.startsWith("/v1/me/inventory/outfits/")) {outfitBody=body;pendingOutfit=std::move(done);}
                else if(path=="/v1/play/grants") {playAuth<<auth;playBodies<<body;if(deferGrant)pendingGrant=std::move(done);else done(200,grant());}
                else if(path=="/v1/play/commands") {playAuth<<auth;playBodies<<body;done(200,{{"state","accepted"}});}
                else if(path=="/v1/me/profile/avatar") {avatars<<body;Q_ASSERT(auth==QByteArray(43,'a'));if(deferAvatar)pendingAvatar=std::move(done);else done(200,{});}
                else if(method=="DELETE"&&!auth.isEmpty()) {const int status=rejectDeleteOnce?401:204;rejectDeleteOnce=false;done(status,{});}
                else done(500,{});
            },
            [this](QString key,auto done){done(true,disk.value(key));},
            [this](QString key,QByteArray bytes,auto done){if(!failStorage)disk[key]=bytes;done(!failStorage);},
            [this](QUrl url){browser=url;return true;},
            [this](QString key){return commerceDisk.value(key);},
            [this](QString key,QByteArray bytes){if(failCommerce)return false;commerceDisk[key]=bytes;return true;}
        };
    }
    QByteArray callback(QString suffix={},QString host={}) {
        QTcpSocket socket;socket.connectToHost(QHostAddress::LocalHost,returnUri.port());
        if(!socket.waitForConnected(1000))return {};
        if(suffix.isEmpty())suffix="?attempt_id="+Attempt+"&handoff_token="+QString(43,'h');
        if(host.isEmpty())host="127.0.0.1:"+QString::number(returnUri.port());
        socket.write("GET "+returnUri.path().toLatin1()+suffix.toLatin1()+" HTTP/1.1\r\nHost: "+host.toLatin1()+"\r\n\r\n");socket.flush();
        QElapsedTimer timer;timer.start();
        while(!socket.bytesAvailable()&&socket.state()!=QAbstractSocket::UnconnectedState&&timer.elapsed()<1500){QCoreApplication::processEvents();QTest::qWait(1);}
        return socket.readAll();
    }
};
}
class BackendAccountTests:public QObject {
    Q_OBJECT
    static QJsonObject offer() {return {{"id","profile.aurora"},{"title","Aurora"},{"description","Northern forest"},{"appearance","aurora"},
        {"price",250},{"revision","1"},{"minimum_level",1},{"kind","permanent_license"},{"available",true}};}
    static QJsonObject inventory() {return {{"player_id",Player},{"revision","1"},{"items",QJsonArray{}},{"catalogue",QJsonArray{offer()}},{"equipped",QJsonValue()}};}
    static QJsonObject collectionWithSlotOffer() {
        auto state=inventory();
        auto scene=offer();scene["purchase_id"]="55555555-5555-4555-8555-555555555555";
        state["items"]=QJsonArray{scene};
        state["outfit_catalogue"]=QJsonArray{QJsonObject{{"id","outfit.slot.1"},{"slot_number",1},{"purpose","outfit_slot"},
            {"title","Look slot 1"},{"revision","1"},{"price",250},{"kind","permanent_license"}}};
        return state;
    }
    static void settle(Harness& h) {
        auto item=h.shopValue["outfit_catalogue"].toArray().first().toObject();item["purchase_id"]="44444444-4444-4444-8444-444444444444";
        h.shopValue["outfit_items"]=QJsonArray{item};h.shopValue["revision"]="2";
        auto receipt=h.purchaseBody;receipt["id"]=item["purchase_id"];receipt["player_id"]=Player;receipt["price"]=receipt.take("expected_price");
        h.shopValue["receipt"]=receipt;
    }
private slots:
    void inventoryUsesFixedAuthenticatedRouteAndFencesOldOwner() {
        Harness h;BackendAccount account;account.setServices(h.services());account.configure("loot-owner");
        int status=0;account.readInventory({}, {},[&](int s,QJsonObject){status=s;});QCOMPARE(status,401);
        account.activate();h.callback();QVERIFY(account.inventoryConnected());
        account.readInventory({}, {},[&](int s,QJsonObject){status=s;});QCOMPARE(status,200);
        QCOMPARE(h.calls.last(),"/v1/me/loot");QCOMPARE(h.lootAuth,QByteArray(43,'a'));
        account.readInventory("2","61",[&](int s,QJsonObject){status=s;});
        QCOMPARE(h.calls.last(),"/v1/me/loot?before=2&revision=61");
        const auto count=h.calls.size();account.readInventory("2&owner=other","61",[&](int s,QJsonObject){status=s;});
        QCOMPARE(status,422);QCOMPARE(h.calls.size(),count);
        account.readInventory({},"61",[&](int s,QJsonObject){status=s;});QCOMPARE(status,422);
        h.deferLoot=true;bool called=false;account.readInventory({}, {},[&](int,QJsonObject){called=true;});
        QVERIFY(bool(h.pendingLoot));account.configure("loot-other-owner");h.pendingLoot(200,{{"player_id",Player}});
        QVERIFY(!called);QVERIFY(!account.inventoryConnected());
    }
    void marketListingUsesTheReviewedPriceOnSubmitAndReplay() {
        Harness h;
        const QString slot="10000000-0000-4000-8000-000000000002";
        const QString venue="10000000-0000-4000-8000-000000000003";
        const QString lease="10000000-0000-4000-8000-000000000004";
        const QString item="10000000-0000-4000-8000-000000000005";
        auto services=h.services();
        const auto fallback=services.request;
        QList<QJsonObject> writes;
        services.request=[&](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply reply) {
            if(path=="/v1/bazaar-worlds/festival") {
                QJsonObject counter{{"id",slot},{"slot",2},{"tenant_id",Player},{"rental_id",lease},{"species","Frog"}};
                reply(200,{{"player_id",Player},{"payments_available",true},{"bazaar_id",venue},{"places",QJsonArray{counter}}});
            } else if(path=="/v1/me/loot") {
                QJsonObject record{{"id",item},{"state","stored"},{"presentation",QJsonObject{{"title","Rope"},{"game","Fixture"}}}};
                reply(200,{{"player_id",Player},{"items",QJsonArray{record}}});
            } else if(path=="/v1/me/bazaar-rentals/"+lease+"/listings") {
                writes.append(body);
                reply(503,{});
            } else fallback(method,path,body,auth,reply);
        };
        BackendAccount account;
        account.setServices(services);
        account.configure("market-price-review");account.activate();h.callback();
        int status=0;
        auto received=[&](int code,QJsonObject){status=code;};
        account.marketCheckout("counter",{{"action","list"},{"slot",2},{"price",25}},received);
        account.confirmMarketListing(99);
        QVERIFY(writes.isEmpty());
        account.chooseMarketItem(0);
        QCOMPARE(account.marketReview()["subject"].toString(),"Rope");
        account.confirmMarketListing(0);
        QVERIFY(writes.isEmpty());
        account.confirmMarketListing(65);
        QCOMPARE(status,503);
        QCOMPARE(writes.size(),1);QCOMPARE(writes.first()["price"].toInt(),65);
        account.marketCheckout("counter",{{"action","resolve"}},received);
        QCOMPARE(account.marketReview()["price"].toInt(),65);
        account.confirmMarketListing(999);
        QCOMPARE(writes.size(),1);
        account.answerMarketReview(true);
        QCOMPARE(writes.size(),2);QCOMPARE(writes.first(),writes.last());
    }
    void bazaarCreationUsesDurableExactPurchaseAndRestoresLostResponse() {
        auto fixture=std::make_shared<BazaarCommerceFixture>();
        const QJsonObject details{{"name","Nym market"},{"description","Meet here"},{"listed",true},{"access","open"}};
        {
            BackendAccount account;fixture->install(account);
            QVERIFY(account.bazaarAccount()["connected"].toBool());
            account.reviewBazaarPurchase();QCOMPARE(fixture->charges,0);
            fixture->failStorage=true;account.confirmPurchase();QCOMPARE(fixture->charges,0);
            fixture->failStorage=false;fixture->loseResponse=true;account.confirmPurchase();QCOMPARE(fixture->charges,1);
            QCOMPARE(fixture->purchaseBody["expected_price"].toInt(),5000);QVERIFY(!fixture->purchaseBody.contains("bazaar"));QVERIFY(!fixture->purchaseBody.contains("kind"));
            QVERIFY(account.bazaarAccount()["bazaarPending"].toBool());
        }
        fixture->loseResponse=false;BackendAccount restored;fixture->install(restored);
        QCOMPARE(fixture->charges,1);QVERIFY(!restored.bazaarAccount()["pending"].toBool());
        QVERIFY(restored.bazaarAccount()["owned"].toMap().isEmpty());QVERIFY(restored.bazaarAccount()["licensed"].toBool());
        int created=0;restored.bazaarRequest("create",details,[&](int status,QJsonObject){created=status;});QCOMPARE(created,200);
        QCOMPARE(restored.bazaarAccount()["owned"].toMap()["name"].toString(),"Nym market");
        restored.reviewBazaarPurchase();restored.confirmPurchase();QCOMPARE(fixture->charges,1);
        QJsonObject edit=details;edit["id"]=fixture->place;edit["revision"]="1";edit["listed"]=false;
        int status=0;restored.bazaarRequest("update",edit,[&](int value,QJsonObject){status=value;});
        QCOMPARE(status,200);QCOMPARE(fixture->edits,1);QCOMPARE(fixture->charges,1);
        QVERIFY(!restored.bazaarAccount()["owned"].toMap()["listed"].toBool());
        auto current=fixture->inventory;fixture->inventory["bazaar"]=QJsonValue();
        restored.refreshShop(); // inventory request issued before creation could arrive late
        QCOMPARE(restored.bazaarAccount()["owned"].toMap()["id"].toString(),fixture->place);
        fixture->inventory["bazaar_license"]=false;restored.refreshShop();
        QVERIFY(restored.bazaarAccount()["licensed"].toBool());fixture->inventory=current;
    }
    void previewNeverSpendsEvenWithOldOffersAndRecoversOnlyByReading() {
        auto fixture=std::make_shared<BazaarCommerceFixture>();
        {
            BackendAccount legacy;fixture->install(legacy);fixture->loseResponse=true;
            legacy.reviewBazaarPurchase();legacy.confirmPurchase();QCOMPARE(fixture->charges,1);
        }
        fixture->loseResponse=false;
        auto services=fixture->services();services.bazaarDevelopmentPayments=false;
        auto transport=services.request;int posts=0;
        services.request=[&](QByteArray method,QString path,QJsonObject body,QByteArray token,BackendAccount::Reply done){
            if(method=="POST"&&(path=="/v1/me/purchases"||path.endsWith("/rent")))++posts;
            transport(method,path,body,token,std::move(done));
        };
        BackendAccount account;account.setServices(services);account.configure("bazaar-forms-test");
        QVERIFY(account.bazaarAccount()["licensed"].toBool());QVERIFY(!account.bazaarAccount()["pending"].toBool());
        account.reviewBazaarPurchase();account.reviewBazaarPurchase(true);account.confirmPurchase();
        account.rentBazaarPlace({{"id",fixture->stall},{"revision","1"},{"weekly_price",100},{"rentable",true}},fixture->place);
        account.resolveBazaarPurchase();
        QCOMPARE(posts,0);QCOMPARE(fixture->charges,1);QCOMPARE(fixture->stallCharges,0);QCOMPARE(fixture->rentCharges,0);
        QVERIFY(account.bazaarAccount()["review"].toMap().isEmpty());QVERIFY(account.bazaarAccount()["stallReview"].toMap().isEmpty());
    }
    void stallPurchaseRequiresSpaceAndRecoversAnExactPaidPlace() {
        auto fixture=std::make_shared<BazaarCommerceFixture>();
        const QJsonObject details{{"name","Nym"},{"description",""},{"listed",true},{"access","open"}};
        {
            BackendAccount account;fixture->install(account);
            account.reviewBazaarPurchase(true);QVERIFY(account.bazaarAccount()["stallReview"].toMap().isEmpty());
            account.reviewBazaarPurchase();account.confirmPurchase();
            account.reviewBazaarPurchase(true);QVERIFY(account.bazaarAccount()["stallReview"].toMap().isEmpty());
            account.bazaarRequest("create",details,[](int,QJsonObject){});
            account.reviewBazaarPurchase(true);QCOMPARE(account.bazaarAccount()["stallReview"].toMap()["price"].toInt(),500);
            fixture->failStorage=true;account.confirmPurchase();QCOMPARE(fixture->stallCharges,0);
            fixture->failStorage=false;fixture->loseResponse=true;account.confirmPurchase();
            QCOMPARE(fixture->stallCharges,1);QVERIFY(account.bazaarAccount()["stallPending"].toBool());
        }
        for(auto it=fixture->commerce.begin();it!=fixture->commerce.end();++it) {
            auto saved=QJsonDocument::fromJson(it.value()).object();auto pending=saved["pending"].toObject();pending["kind"]=QJsonValue();saved["pending"]=pending;
            it.value()=QJsonDocument(saved).toJson();
        }
        fixture->loseResponse=false;BackendAccount restored;auto services=fixture->services();auto transport=services.request;
        bool lookupLost=true;
        services.request=[&](QByteArray method,QString path,QJsonObject body,QByteArray token,BackendAccount::Reply done){
            if(lookupLost&&path.startsWith("/v1/me/purchases/")){done(0,{});return;}transport(method,path,body,token,std::move(done));
        };
        restored.setServices(services);restored.configure("bazaar-forms-test");
        QVERIFY(restored.bazaarAccount()["pending"].toBool());lookupLost=false;restored.resolveBazaarPurchase();
        QVERIFY(!fixture->purchaseBody.contains("kind"));
        QCOMPARE(fixture->stallCharges,1);QVERIFY(!restored.bazaarAccount()["pending"].toBool());
        QCOMPARE(restored.progression()["balance"].toInt(),4500);
        fixture->malformedPlace=true;restored.reviewBazaarPurchase(true);restored.confirmPurchase();
        QCOMPARE(fixture->stallCharges,2);QVERIFY(restored.bazaarAccount()["pending"].toBool());
        fixture->malformedPlace=false;restored.resolveBazaarPurchase();
        QCOMPARE(fixture->stallCharges,2);QVERIFY(!restored.bazaarAccount()["pending"].toBool());
        QCOMPARE(restored.progression()["balance"].toInt(),4000);
    }
    void rentalPaymentIsDurableRecoveredAndRejectsWrongReceipt() {
        auto fixture=std::make_shared<BazaarCommerceFixture>();fixture->loseResponse=true;
        QJsonObject place{{"id",fixture->stall},{"revision","1"},{"weekly_price",100},{"rentable",true}};
        {
            BackendAccount account;fixture->install(account);
            account.rentBazaarPlace(place,fixture->place);
            QCOMPARE(fixture->rentCharges,1);QVERIFY(account.bazaarAccount()["rentalPending"].toBool());
            account.rentBazaarPlace(place,fixture->place);QCOMPARE(fixture->rentCharges,1);
        }
        fixture->loseResponse=false;
        BackendAccount restored;fixture->install(restored);
        QVERIFY(!restored.bazaarAccount()["pending"].toBool());QCOMPARE(fixture->rentCharges,1);
        QCOMPARE(restored.progression()["balance"].toInt(),9900);QVERIFY(!restored.progression()["stale"].toBool());
        auto other=std::make_shared<BazaarCommerceFixture>();other->failStorage=true;
        BackendAccount blocked;other->install(blocked);blocked.configure("rental-no-storage");blocked.rentBazaarPlace(place,other->place);
        QCOMPARE(other->rentCharges,0);
        other->failStorage=false;other->badReceipt=true;blocked.rentBazaarPlace(place,other->place);
        QCOMPARE(other->rentCharges,1);QVERIFY(blocked.bazaarAccount()["pending"].toBool());
        other->badReceipt=false;blocked.resolveBazaarPurchase();
        QCOMPARE(other->rentCharges,1);QVERIFY(!blocked.bazaarAccount()["pending"].toBool());
    }
    void bazaarRejectsMismatchedReceiptAndMalformedOwnedSettings() {
        auto fixture=std::make_shared<BazaarCommerceFixture>();fixture->badReceipt=true;
        BackendAccount account;fixture->install(account);
        account.reviewBazaarPurchase();account.confirmPurchase();
        QCOMPARE(fixture->charges,1);QVERIFY(account.bazaarAccount()["pending"].toBool());
        QVERIFY(account.bazaarAccount()["owned"].toMap().isEmpty());
        int status=0;account.bazaarRequest("update",{{"id",fixture->place},{"revision","1"},{"owner_id","forged"}},[&](int value,QJsonObject){status=value;});
        QCOMPARE(status,422);QCOMPARE(fixture->edits,0);
    }
    void patreonReturnWaitsForSessionRefresh() {
        BackendAccount account;Harness h;auto services=h.services();auto base=services.request;
        BackendAccount::Reply refresh;int claims=0;
        QJsonObject support{{"provider","patreon"},{"available",true},{"state","unlinked"},{"multiplier",1}};
        services.request=[&](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
            if(path=="/v1/auth/login-attempts/claim") {
                auto value=credentials();value["expires_at"]=QDateTime::currentDateTimeUtc().addSecs(61).toString(Qt::ISODateWithMs);done(200,value);
            }else if(path=="/v1/auth/refresh")refresh=std::move(done);
            else if(path=="/v1/me/support")done(200,support);
            else if(path.endsWith("/support/patreon/attempts")) {
                h.returnUri=QUrl(body["return_uri"].toString());
                done(201,{{"attempt_id",Attempt},{"authorization_url","https://traineros-api.abysstail.art/v1/support/patreon/start?attempt_id="+Attempt}});
            }else if(path.endsWith("/support/patreon/claim")) {
                ++claims;QCOMPARE(auth,QByteArray(43,'b'));QCOMPARE(body["claim_verifier"].toString().size(),43);
                support["state"]="connected";done(200,support);
            }else if(auth==QByteArray(43,'b'))done(503,{});
            else base(method,path,body,auth,done);
        };
        account.setServices(services);account.configure("patreon-refresh");account.activate();h.callback();
        account.refreshSupport();account.activateSupport(0);
        QTRY_VERIFY_WITH_TIMEOUT(bool(refresh),3000);
        QVERIFY(!h.callback().isEmpty());QCOMPARE(claims,0);QVERIFY(account.support()["busy"].toBool());
        auto value=credentials();value["access_token"]=QString(43,'b');refresh(200,value);
        QCOMPARE(claims,1);QVERIFY(!account.support()["busy"].toBool());
        QCOMPARE(account.support()["state"].toString(),QString("connected"));
    }
    void patreonUsesCurrentAccountAndNativeReturnWithoutSigningOut() {
        BackendAccount account;Harness h;auto services=h.services();auto base=services.request;
        QJsonObject support{{"provider","patreon"},{"available",true},{"state","unlinked"},{"multiplier",1}};
        QJsonObject claim;int disconnected=0;
        services.request=[&](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
            if(path.startsWith("/v1/me/support")) {
                QCOMPARE(auth,QByteArray(43,'a'));
                if(path.endsWith("/attempts")) {
                    h.returnUri=QUrl(body["return_uri"].toString());
                    QCOMPARE(body["claim_challenge"].toString().size(),43);
                    done(201,{{"attempt_id",Attempt},{"authorization_url","https://traineros-api.abysstail.art/v1/support/patreon/start?attempt_id="+Attempt}});
                }else {if(path.endsWith("/claim")){claim=body;support["state"]="connected";support["multiplier"]=2;}
                    if(method=="DELETE"){++disconnected;support["state"]="disconnected";support["multiplier"]=1;}
                    done(200,support);}
            }else base(method,path,body,auth,done);
        };
        account.setServices(services);account.configure("patreon-native");account.activate();h.callback();
        account.refreshSupport();account.activateSupport(0);
        QVERIFY(account.support()["pending"].toBool());QCOMPARE(account.snapshot()["state"].toString(),QString("signed_in"));
        QCOMPARE(h.browser.path(),QString("/v1/support/patreon/start"));
        QVERIFY(!h.callback().isEmpty());QCOMPARE(claim["claim_verifier"].toString().size(),43);
        QVERIFY(!account.support()["pending"].toBool());QCOMPARE(account.support()["multiplier"].toInt(),2);
        account.activateSupport(2);QVERIFY(account.support()["review"].toBool());QCOMPARE(disconnected,0);
        account.activateSupport(3);QVERIFY(!account.support()["review"].toBool());
        account.activateSupport(2);account.activateSupport(2);QCOMPARE(disconnected,1);
        account.activateSupport(0);QVERIFY(account.support()["pending"].toBool());
        account.browserFailed("Browser failed");QVERIFY(!account.support()["pending"].toBool());
        QCOMPARE(account.snapshot()["state"].toString(),QString("signed_in"));
    }
    void patreonCancelledOrOldOwnerResponseCannotOpenBrowser() {
        BackendAccount account;Harness h;auto services=h.services();auto base=services.request;BackendAccount::Reply pending;
        services.request=[&](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
            if(path=="/v1/me/support")done(200,{{"provider","patreon"},{"available",true},{"state","unlinked"},{"multiplier",1}});
            else if(path.endsWith("/support/patreon/attempts"))pending=done;
            else base(method,path,body,auth,done);
        };
        account.setServices(services);account.configure("patreon-cancel");account.activate();h.callback();account.refreshSupport();
        account.activateSupport(0);QVERIFY(pending);account.activateSupport(0);h.browser=QUrl();
        pending(201,{{"attempt_id",Attempt},{"authorization_url","https://traineros-api.abysstail.art/v1/support/patreon/start"}});
        QVERIFY(h.browser.isEmpty());QCOMPARE(account.snapshot()["state"].toString(),QString("signed_in"));
        account.activateSupport(0);account.configure("patreon-new-owner");
        pending(201,{{"attempt_id",Attempt},{"authorization_url","https://traineros-api.abysstail.art/v1/support/patreon/start"}});
        QVERIFY(h.browser.isEmpty());QVERIFY(account.support()["state"].toString().isEmpty());
    }
    void profileReadRequiresAccountAndBoundsIdentityAndCursor() {
        BackendAccount account;Harness h;auto services=h.services();auto base=services.request;
        BackendAccount::Reply pending;int publicCalls=0;
        services.request=[&](QByteArray method,QString path,QJsonObject body,QByteArray auth,BackendAccount::Reply done){
            if(path.startsWith("/v1/profiles/")){++publicCalls;QCOMPARE(auth,QByteArray(43,'a'));pending=done;}
            else base(method,path,body,auth,done);
        };
        account.setServices(services);int code=0;
        account.viewProfile(Player,{},{},[&](int c,QJsonObject){code=c;});QCOMPARE(code,401);QCOMPARE(publicCalls,0);
        account.configure("profile-test");account.activate();h.callback();
        QCOMPARE(account.snapshot()["state"].toString(),QString("signed_in"));
        account.viewProfile({},"../../me",{},[&](int c,QJsonObject){code=c;});QCOMPARE(code,422);
        account.viewProfile(Player,{},"1&private=true",[&](int c,QJsonObject){code=c;});QCOMPARE(code,422);QCOMPARE(publicCalls,0);
        account.viewProfile({},"12345","10",[&](int c,QJsonObject){code=c;});QCOMPARE(publicCalls,1);QVERIFY(pending);
        code=0;account.configure("different-owner");pending(200,{{"player_id",Player}});QCOMPARE(code,0);
    }
    void groupedCeremonyFreezesAndAcknowledgesOneMoment() {
        Harness h;h.shopEnabled=true;h.shopValue=inventory();
        auto row=[](QString id,QString kind,int game,int level){return QJsonObject{{"id",id},{"player_id",Player},{"title","An adventure"},{"kind",kind},{"game_id",game},{"level",level},{"earned_at",QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs)}};};
        auto beaten=row("44444444-4444-4444-8444-444444444441","beaten",7,0);
        auto complete=row("44444444-4444-4444-8444-444444444442","completed",7,0);
        auto slot=row("44444444-4444-4444-8444-444444444443","outfit_slot",0,3);
        auto clothing=row("44444444-4444-4444-8444-444444444445","clothing",0,4);
        QJsonArray rows{beaten,slot,complete,clothing};
        h.prizeValue={{"player_id",Player},{"revision","1"},{"pending",4},{"items",rows},{"waiting",rows},{"shelf",QJsonArray{}},{"upcoming",QJsonArray{}}};
        h.prizeValue["collection"]=QJsonArray{QJsonObject{{"key","game:7"},{"grants",QJsonArray{beaten,complete}}},QJsonObject{{"key","level:3"},{"grants",QJsonArray{slot}}},QJsonObject{{"key","level:4"},{"grants",QJsonArray{clothing}}}};
        BackendAccount a;a.setServices(h.services());a.configure("grouped-prizes");a.activate();h.callback();a.refreshPrizes();
        QCOMPARE(a.prizes()["items"].toList().size(),3);
        a.selectPrize(1);
        auto groups=h.prizeValue["collection"].toArray();
        groups.prepend(groups.takeAt(2));
        h.prizeValue["collection"]=groups;
        a.refreshPrizes();
        QCOMPARE(a.prizes()["index"].toInt(),2);
        QCOMPARE(a.prizes()["selected"].toMap()["level"].toInt(),3);
        h.prizeBody={};
        a.removeDisplayedTrophy(999);
        QVERIFY(h.prizeBody.isEmpty());
        h.prizeValue["shelf"]=QJsonArray{QJsonObject{{"game_id",42},{"title","Earlier trophy"}}};
        a.refreshPrizes();
        a.removeDisplayedTrophy(42);
        QVERIFY(h.prizeBody["games"].isArray());
        QVERIFY(h.prizeBody["games"].toArray().isEmpty());
        a.celebratePrizes();QCOMPARE(a.prizes()["ceremony"].toMap()["grants"].toList().size(),2);
        auto extra=row("44444444-4444-4444-8444-444444444444","hardcore",7,0);
        rows.append(extra);h.prizeValue["waiting"]=rows;h.prizeValue["items"]=rows;h.prizeValue["pending"]=5;
        a.refreshPrizes();QCOMPARE(a.prizes()["ceremony"].toMap()["grants"].toList().size(),2);
        h.deferPrizes=true;a.closeCelebration(true);auto failed=h.pendingPrizes;failed(503,{});
        QVERIFY(a.prizes()["celebrating"].toBool());QCOMPARE(a.prizes()["ceremonyRemaining"].toInt(),2);
        a.closeCelebration(true);QCOMPARE(h.prizeBody["ids"].toArray(),QJsonArray({beaten["id"],complete["id"]}));
        auto saved=h.pendingPrizes;saved(200,h.prizeValue);
        QCOMPARE(a.prizes()["ceremony"].toMap()["level"].toInt(),3);
        QCOMPARE(a.prizes()["ceremony"].toMap()["grants"].toList().size(),2);
        QCOMPARE(a.prizes()["ceremony"].toMap()["title"].toString(),QString("Levels 3–4"));
        a.closeCelebration(false);QVERIFY(!a.prizes()["celebrating"].toBool());
        a.celebratePrizes();QCOMPARE(a.prizes()["ceremony"].toMap()["grants"].toList().size(),3);
        a.configure("other-grouped-owner");QVERIFY(!a.prizes()["celebrating"].toBool());
    }

    void earnedSlotsAndPrizeOwnerRecovery() {
        Harness h;h.shopEnabled=true;h.shopValue=inventory();
        const QString id="44444444-4444-4444-8444-444444444444";
        QJsonObject slot{{"id","outfit.level.3"},{"slot_number",67},{"purpose","outfit_slot"},{"kind","permanent_license"},{"revision","1"},{"price",0},{"title","Level 3 look slot"},{"grant_id",id}};
        h.shopValue["outfit_items"]=QJsonArray{slot};h.shopValue["outfit_catalogue"]=QJsonArray{};h.shopValue["outfits"]=QJsonArray{};
        const auto now=QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
        QJsonObject prize{{"id",id},{"player_id",Player},{"title","Level 3 look slot"},{"kind","outfit_slot"},{"earned_at",now}};
        h.prizeValue={{"player_id",Player},{"revision","1"},{"pending",1},{"items",QJsonArray{prize}},{"waiting",QJsonArray{prize}},{"shelf",QJsonArray{}},{"upcoming",QJsonArray{}}};
        BackendAccount a;a.setServices(h.services());a.configure("prize-owner");a.activate();h.callback();a.refreshPrizes();
        QCOMPARE(a.outfits()["items"].toList().size(),1);QCOMPARE(a.prizes()["pending"].toInt(),1);
        a.celebratePrizes();QVERIFY(a.prizes()["celebrating"].toBool());a.closeCelebration(false);
        QVERIFY(!a.prizes()["celebrating"].toBool());QCOMPARE(a.prizes()["pending"].toInt(),1);
        a.celebratePrizes();a.closeCelebration(true);QCOMPARE(h.prizeBody["ids"].toArray(),QJsonArray{id});
        h.deferPrizes=true;a.refreshPrizes();auto reply=h.pendingPrizes;
        a.configure("prize-other");reply(200,h.prizeValue);QVERIFY(a.prizes()["items"].toList().isEmpty());
        h.loseRefresh=true;a.configure("prize-owner");QCOMPARE(a.prizes()["pending"].toInt(),1);QVERIFY(a.prizes()["stale"].toBool());
        Harness replacement;auto old=h.prizeValue;const QString oldPlayer="99999999-9999-4999-8999-999999999999";
        old["player_id"]=oldPlayer;
        for(const auto key:{"items","waiting"}){QJsonArray rows;for(const auto v:old[key].toArray()){auto row=v.toObject();row["player_id"]=oldPlayer;rows.append(row);}old[key]=rows;}
        auto services=replacement.services();services.readCommerce=[old](QString){return QJsonDocument(QJsonObject{{"prizes",old}}).toJson();};
        BackendAccount switched;switched.setServices(services);switched.configure("changed-backend-account");
        QCOMPARE(switched.prizes()["pending"].toInt(),1);switched.activate();replacement.callback();
        QVERIFY(switched.prizes()["items"].toList().isEmpty());QVERIFY(!replacement.commerceDisk.isEmpty());
        QVERIFY(QJsonDocument::fromJson(replacement.commerceDisk.cbegin().value()).object()["prizes"].toObject().isEmpty());
    }

    void outfitAutosaveCoalescesAndRecoversLostResponse() {
        Harness h;h.shopEnabled=true;h.shopValue=inventory();
        QJsonObject slot{{"id","outfit.slot.1"},{"slot_number",1},{"purpose","outfit_slot"},{"kind","permanent_license"},{"revision","1"},{"price",100},{"title","Set"},{"purchase_id","44444444-4444-4444-8444-444444444444"}};
        QJsonObject recipe{{"schema",1},{"packRevision",QString(64,'a')},{"appearance",AvatarAssets::defaults()}};
        QJsonObject saved{{"offer_id",slot["id"]},{"player_id",Player},{"revision","1"},{"name","Weekend"},{"recipe",recipe}};
        h.shopValue["outfit_catalogue"]=QJsonArray{slot};h.shopValue["outfit_items"]=QJsonArray{slot};h.shopValue["outfits"]=QJsonArray{saved};
        BackendAccount account;account.setServices(h.services());account.configure("autosave-owner");account.activate();h.callback();
        auto changed=recipe;auto appearance=changed["appearance"].toObject();appearance["shirtColor"]="#abcdef";changed["appearance"]=appearance;
        QVERIFY(account.queueOutfit("outfit.slot.1","Weekend",changed,"1"));QVERIFY(h.pendingOutfit);
        auto newest=changed;appearance["hair"]="bob";newest["appearance"]=appearance;
        QVERIFY(account.queueOutfit("outfit.slot.1","Weekend",newest,"1"));
        saved["recipe"]=changed;saved["revision"]="2";h.shopValue["outfits"]=QJsonArray{saved};h.shopValue["revision"]="2";
        auto first=h.pendingOutfit;h.pendingOutfit={};first(200,h.shopValue);
        QTRY_VERIFY(bool(h.pendingOutfit));QCOMPARE(h.outfitBody["revision"],QJsonValue("2"));QCOMPARE(h.outfitBody["recipe"],QJsonValue(newest));
        saved["recipe"]=newest;saved["revision"]="3";h.shopValue["outfits"]=QJsonArray{saved};h.shopValue["revision"]="3";
        auto second=h.pendingOutfit;h.pendingOutfit={};second(0,{});
        QVERIFY(account.outfits()["items"].toList()[0].toMap()["local"].toBool());
        account.refreshShop();QTRY_VERIFY(!account.outfits()["items"].toList()[0].toMap()["local"].toBool());
        // Another device wins before an offline local edit reconnects.
        appearance["hair"]="crop";changed["appearance"]=appearance;
        QVERIFY(account.queueOutfit("outfit.slot.1","Weekend",changed,"3"));
        auto third=h.pendingOutfit;h.pendingOutfit={};third(0,{});
        saved["revision"]="4";saved["name"]="Other device";h.shopValue["outfits"]=QJsonArray{saved};h.shopValue["revision"]="4";
        account.refreshShop();QTRY_VERIFY(account.outfits()["items"].toList()[0].toMap()["conflict"].toBool());
        QVERIFY(!h.pendingOutfit);account.resolveOutfitConflict("outfit.slot.1",false);
        QCOMPARE(account.outfits()["items"].toList()[0].toMap()["saved"].toMap()["name"].toString(),"Other device");
    }
    void offlineOutfitKeepsEditsAfterSale_data() {
        QTest::addColumn<bool>("restart");
        QTest::addColumn<bool>("removedLocally");
        QTest::addColumn<bool>("remoteRename");
        QTest::newRow("sale before write reply")<<false<<false<<false;
        QTest::newRow("keep offline edits after concurrent rename")<<false<<false<<true;
        QTest::newRow("same piece already removed offline")<<false<<true<<false;
        QTest::newRow("legacy offline draft with replacement copy after restart")<<true<<false<<false;
    }
    void offlineOutfitKeepsEditsAfterSale() {
        QFETCH(bool,restart);QFETCH(bool,removedLocally);QFETCH(bool,remoteRename);
        Harness h;h.shopEnabled=true;h.shopValue=inventory();
        const QString id="outfit.slot.1", part="aaaaaaaa-1111-4111-8111-111111111111";
        const QJsonObject slot{{"id",id},{"slot_number",1},{"purpose","outfit_slot"},{"kind","permanent_license"},
            {"revision","1"},{"price",100},{"title","Set"},{"purchase_id",Attempt}};
        const auto basic=AvatarAssets::defaults();
        auto worn=AvatarAssets::withGarment(basic,{{"id",part},{"sku","mage.top"},{"colors",QJsonObject{{"trim","sea-glass"}}}});
        const QJsonObject recipe{{"schema",1},{"packRevision",QString(64,'a')},{"appearance",worn}};
        QJsonObject saved{{"offer_id",id},{"player_id",Player},{"revision","1"},{"name","Weekend"},{"recipe",recipe}};
        h.shopValue["outfit_items"]=QJsonArray{slot};h.shopValue["outfits"]=QJsonArray{saved};
        auto account=std::make_unique<BackendAccount>();account->setServices(h.services());
        account->configure("sale-offline");account->activate();h.callback();
        auto draft=recipe;
        if(removedLocally)worn=basic;
        if(restart)worn=AvatarAssets::withGarment(worn,{{"id",Attempt},{"sku","mage.top"},{"colors",QJsonObject{{"trim","rose-gold"}}}});
        worn["bottom"]="golf-shorts";draft["appearance"]=worn;
        QVERIFY(account->queueOutfit(id,"Golf",draft,"1"));QVERIFY(h.pendingOutfit);
        auto remote=recipe;remote["appearance"]=basic;
        saved["recipe"]=remote;saved["revision"]="2";h.shopValue["outfits"]=QJsonArray{saved};h.shopValue["revision"]="2";
        if(remoteRename){saved["name"]="Another name";h.shopValue["outfits"]=QJsonArray{saved};}
        auto stale=std::move(h.pendingOutfit);
        if(restart){
            stale(0,{});account.reset();
            auto& bytes=h.commerceDisk.begin().value();
            auto cache=QJsonDocument::fromJson(bytes).object();
            auto writes=cache["outfitWrites"].toObject();auto legacy=writes[id].toObject();
            legacy.remove("base");writes[id]=legacy;cache["outfitWrites"]=writes;
            bytes=QJsonDocument(cache).toJson();
            account=std::make_unique<BackendAccount>();account->setServices(h.services());account->configure("sale-offline");
        }else stale(409,{{"code","garment_not_owned"}});
        if(remoteRename){
            QTRY_VERIFY(account->outfits()["items"].toList().first().toMap()["conflict"].toBool());
            QVERIFY(!h.pendingOutfit);account->resolveOutfitConflict(id,true);
        }
        QTRY_VERIFY(bool(h.pendingOutfit));QCOMPARE(h.outfitBody["revision"],QJsonValue("2"));
        auto repaired=restart?worn:basic;repaired["bottom"]="golf-shorts";draft["appearance"]=repaired;
        QCOMPARE(h.outfitBody["recipe"].toObject(),draft);QCOMPARE(h.outfitBody["name"],QJsonValue("Golf"));
        saved["recipe"]=draft;saved["name"]="Golf";saved["revision"]="3";h.shopValue["outfits"]=QJsonArray{saved};
        auto ack=std::move(h.pendingOutfit);ack(200,h.shopValue);
        const auto row=account->outfits()["items"].toList().first().toMap();
        QVERIFY(!row["local"].toBool());QCOMPARE(row["removed"].toMap()[part].toString(),"mage.top");
    }
    void outfitPurchaseRecoveryAndCachedOwnerIsolation() {
        Harness h;h.shopEnabled=true;h.shopValue=inventory();
        const QJsonObject slot{{"id","outfit.slot.1"},{"slot_number",1},{"purpose","outfit_slot"},{"title","Look slot 1"},
            {"revision","1"},{"price",250},{"kind","permanent_license"}};
        h.shopValue["outfit_catalogue"]=QJsonArray{slot};
        {
            BackendAccount a;a.setServices(h.services());a.configure("outfit-owner");a.activate();h.callback();
            a.reviewOutfitSlot();QCOMPARE(a.shop()["review"].toMap()["id"].toString(),"outfit.slot.1");
            QVERIFY(h.purchaseBody.isEmpty());a.confirmPurchase();
            auto owned=slot;owned["purchase_id"]="44444444-4444-4444-8444-444444444444";
            h.shopValue["outfit_items"]=QJsonArray{owned};h.shopValue["revision"]="2";
            const QJsonObject recipe{{"schema",1},{"packRevision",QString(64,'a')},{"appearance",AvatarAssets::defaults()}};
            h.shopValue["outfits"]=QJsonArray{QJsonObject{{"player_id",Player},{"offer_id","outfit.slot.1"},{"revision","1"},{"name","Everyday"},{"recipe",recipe}}};
            auto receipt=h.purchaseBody;receipt["id"]=owned["purchase_id"];receipt["player_id"]=Player;receipt["price"]=receipt.take("expected_price");h.shopValue["receipt"]=receipt;
            h.pendingPurchase(0,{}); // Server succeeded, client lost the response.
        }
        const int charges=h.calls.count("/v1/me/purchases");
        BackendAccount restored;restored.setServices(h.services());restored.configure("outfit-owner");
        QCOMPARE(h.calls.count("/v1/me/purchases"),charges);QVERIFY(!restored.shop()["pending"].toBool());
        QCOMPARE(restored.outfits()["items"].toList().size(),1);
        QCOMPARE(restored.outfits()["items"].toList()[0].toMap()["saved"].toMap()["name"].toString(),"Everyday");
        QCOMPARE(restored.shop()["items"].toList().size(),1); // Only Classic is owned. Slots and unowned scenes stay out of the picker.
        restored.configure("other-local-owner");QVERIFY(restored.outfits()["items"].toList().isEmpty());
        h.loseRefresh=true;restored.configure("outfit-owner");
        QCOMPARE(restored.outfits()["items"].toList().size(),1);QVERIFY(restored.outfits()["stale"].toBool());
    }
    void supportCreditsKeepXpAndAcceptOnlyValidBonusHistory() {
        Harness h;h.progressionOk=true;
        const auto date=QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
        h.progress={{"player_id",Player},{"balance",1000},{"revision","31"},{"history",QJsonArray{}},
            {"mastery",QJsonObject{{"xp",2000},{"level",5},{"level_xp",200},{"next_level_xp",700}}},{"checked_at",date}};
        BackendAccount a;a.setServices(h.services());a.configure("support-credit");a.activate();h.callback();
        QSignalSpy earned(&a,&BackendAccount::rewardsEarned);
        auto bonus=QJsonObject{{"id","44444444-4444-4444-8444-444444444444"},{"source","support.topup"},
            {"title","Completed set"},{"xp",0},{"sparks",1100},{"support_multiplier",3},{"earned_at",date}};
        h.progress["balance"]=2100;h.progress["revision"]="32";h.progress["history"]=QJsonArray{bonus};
        h.progress["support"]=QJsonObject{{"multiplier",3},{"verified_until",QDateTime::currentDateTimeUtc().addDays(1).toString(Qt::ISODateWithMs)}};
        a.refreshProgression(false);QCOMPARE(earned.size(),1);QCOMPARE(earned[0][0].toLongLong(),0);QCOMPARE(earned[0][1].toLongLong(),1100);
        QCOMPARE(a.progression()["mastery"].toMap()["xp"].toInt(),2000);QCOMPARE(a.progression()["support"].toMap()["multiplier"].toInt(),3);
        a.refreshProgression(false);QCOMPARE(earned.size(),1);
        bonus["xp"]=1;h.progress["history"]=QJsonArray{bonus};a.refreshProgression(false);QVERIFY(a.progression()["stale"].toBool());
        bonus["xp"]=0;bonus["support_multiplier"]=4;h.progress["history"]=QJsonArray{bonus};a.refreshProgression(false);QVERIFY(a.progression()["stale"].toBool());
        bonus["support_multiplier"]=3;h.progress["history"]=QJsonArray{bonus};h.progress["support"]=QJsonObject{{"multiplier",9}};
        a.refreshProgression(false);QVERIFY(!a.progression()["stale"].toBool());QVERIFY(a.progression()["support"].toMap().isEmpty());
    }
    void operatorFundingIsAcceptedWithoutXpAndRejectsMalformedHistory() {
        Harness h;h.progressionOk=true;
        const auto date=QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
        auto grant=QJsonObject{{"id","44444444-4444-4444-8444-444444444444"},{"source","operator.test_grant"},
            {"title","Test funding"},{"xp",0},{"sparks",100000},{"earned_at",date}};
        h.progress={{"player_id",Player},{"balance",100000},{"revision","1"},{"history",QJsonArray{grant}},
            {"mastery",QJsonObject{{"xp",0},{"level",1},{"level_xp",0},{"next_level_xp",300}}},{"checked_at",date}};
        BackendAccount a;a.setServices(h.services());a.configure("test-funding");a.activate();h.callback();
        QCOMPARE(a.progression()["balance"].toInt(),100000);QVERIFY(!a.progression()["stale"].toBool());
        QCOMPARE(a.progression()["mastery"].toMap()["xp"].toInt(),0);
        for(const auto bad:QJsonArray{0,-1,1000001}) {
            auto invalid=grant;invalid["sparks"]=bad;h.progress["history"]=QJsonArray{invalid};
            a.refreshProgression(false);QVERIFY(a.progression()["stale"].toBool());
        }
        grant["xp"]=1;h.progress["history"]=QJsonArray{grant};a.refreshProgression(false);QVERIFY(a.progression()["stale"].toBool());
    }
    void supportPreviewRejectsMalformedStaleAndUnsettledBalances() {
        Harness h;h.progressionOk=true;h.shopEnabled=true;h.shopValue=collectionWithSlotOffer();
        const QJsonObject preview{{"policy","support-preview-2026-10-v1"},{"state","calculation_only"},{"activation_available",false},
            {"eligible_rewards",31},{"base_sparks",1000},{"credited_reward_sparks",1000},{"options",QJsonArray{
                QJsonObject{{"id","support-x2"},{"title","Support x2"},{"multiplier",2},{"top_up",1000},{"potential_balance",1750}},
                QJsonObject{{"id","support-x3"},{"title","Support x3"},{"multiplier",3},{"top_up",2000},{"potential_balance",2750}}}}};
        h.progress={{"player_id",Player},{"balance",750},{"revision","32"},{"history",QJsonArray{}},{"support_preview",preview},
            {"mastery",QJsonObject{{"xp",2000},{"level",5},{"level_xp",200},{"next_level_xp",700}}},
            {"checked_at",QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs)}};
        BackendAccount a;a.setServices(h.services());a.configure("support-alice");a.activate();h.callback();
        auto known=[&]{return !a.progression()["support_preview"].toMap().isEmpty();};
        QVERIFY(known());
        for(int bad=0;bad<5;++bad) {
            auto invalid=preview;auto options=preview["options"].toArray();auto row=options[1].toObject();
            if(bad==0)row["potential_balance"]=3000;
            else if(bad==1)row["top_up"]=-1;
            else if(bad==2)row["multiplier"]=2;
            else if(bad==3)invalid["activation_available"]=true;
            else invalid["policy"]="unknown";
            options[1]=row;invalid["options"]=options;h.progress["support_preview"]=invalid;a.refreshProgression(false);
            QVERIFY(!known());QCOMPARE(a.progression()["balance"].toInt(),750);QVERIFY(!a.progression()["stale"].toBool());
        }
        h.progress["support_preview"]=preview;a.refreshProgression(false);QVERIFY(known());
        h.deferProgression=true;a.refreshProgression(false);QVERIFY(!known());
        auto reply=std::move(h.pendingProgression);reply(503,{});QVERIFY(!known());QVERIFY(a.progression()["stale"].toBool());
        h.deferProgression=false;a.refreshProgression(false);QVERIFY(known());
        a.reviewOutfitSlot();a.confirmPurchase();QVERIFY(h.pendingPurchase);QVERIFY(!known());
        settle(h);h.deferProgression=true;h.pendingPurchase(200,h.shopValue);QVERIFY(!known());
        reply=std::move(h.pendingProgression);QVERIFY(reply);reply(200,h.progress);QVERIFY(known());
        h.deferProgression=true;a.refreshProgression(false);reply=std::move(h.pendingProgression);
        a.configure("support-bob");reply(200,h.progress);QVERIFY(!known());QVERIFY(!a.progression()["known"].toBool());
    }
    void purchaseNeedsReviewAndDurableIntentThenRestoresLostResponse() {
        Harness h;h.shopEnabled=true;h.shopValue=collectionWithSlotOffer();
        {
            BackendAccount a;a.setServices(h.services());a.configure("shop-alice");a.activate();h.callback();
            a.reviewOutfitSlot();QVERIFY(!a.shop()["review"].toMap().isEmpty());QVERIFY(!h.pendingPurchase);
            h.failCommerce=true;a.confirmPurchase();QVERIFY(!h.pendingPurchase);QVERIFY(a.shop()["status"].toString().contains("Nothing was sent"));
            h.failCommerce=false;a.confirmPurchase();QVERIFY(h.pendingPurchase);QVERIFY(a.shop()["pending"].toBool());
            QVERIFY(QJsonDocument::fromJson(h.commerceDisk.values().first()).object()["pending"].toObject().contains("operation_id"));
            const auto body=h.purchaseBody;a.confirmPurchase();QCOMPARE(h.purchaseBody,body);
            settle(h);h.pendingPurchase(0,{});QVERIFY(a.shop()["pending"].toBool());
        }
        const auto charged=h.calls.count("/v1/me/purchases");
        BackendAccount restored;restored.setServices(h.services());restored.configure("shop-alice");
        QVERIFY(!restored.shop()["pending"].toBool()); // Receipt recovered after verified session restore.
        QCOMPARE(h.calls.count("/v1/me/purchases"),charged);
        restored.selectShopItem(1);QVERIFY(restored.shop()["selected"].toMap()["owned"].toBool());
        restored.activateShopItem();QCOMPARE(restored.profileAppearance(),"aurora");
        restored.selectShopItem(0);restored.activateShopItem();QVERIFY(restored.profileAppearance().isEmpty());
    }
    void purchaseLateOwnerResponseAndOfflineAppearanceAreIsolated() {
        Harness h;h.shopEnabled=true;h.shopValue=collectionWithSlotOffer();
        BackendAccount a;a.setServices(h.services());a.configure("shop-first");a.activate();h.callback();
        a.reviewOutfitSlot();a.confirmPurchase();auto late=std::move(h.pendingPurchase);settle(h);
        a.configure("shop-second");late(200,h.shopValue);QVERIFY(a.profileAppearance().isEmpty());QVERIFY(!a.shop()["pending"].toBool());
        a.configure("shop-first");a.selectShopItem(1);a.activateShopItem();QCOMPARE(a.profileAppearance(),"aurora");
        a.configure("shop-third");h.loseRefresh=true;a.configure("shop-first");
        QCOMPARE(a.profileAppearance(),"aurora");QVERIFY(a.shop()["stale"].toBool());QVERIFY(!a.shop()["connected"].toBool());
        a.configure("shop-third");QVERIFY(a.profileAppearance().isEmpty());
    }
    void vaultJobsFromConcurrentShortLivedWorkersReturnOnReceiverThread() {
#ifndef Q_OS_WIN
        QSKIP("Windows credential-store regression; no desktop vault prompts on Linux CI");
#else
        int completed=0, abandoned=0;
        QList<QThread*> workers;
        for(int i=0;i<4;++i) {
            auto* worker=QThread::create([this,&completed,&abandoned]{
                for(int j=0;j<8;++j) {
                    QObject transient;
                    const auto key=QUuid::createUuid().toString();
                    KeychainRequest::run("TrainerOS.ReadOnlyRegression",key,KeychainRequest::Read,{},&transient,
                        [&abandoned](int,QByteArray){++abandoned;});
                    KeychainRequest::run("TrainerOS.ReadOnlyRegression",key,KeychainRequest::Read,{},this,
                        [this,&completed](int,QByteArray bytes){
                            QCOMPARE(QThread::currentThread(),thread());
                            QVERIFY(bytes.isEmpty());++completed;
                        });
                }
            });
            workers.append(worker);worker->start();
        }
        for(auto* worker:workers){worker->wait();delete worker;}
        QTRY_COMPARE_WITH_TIMEOUT(completed,32,10000);
        QCOMPARE(abandoned,0);
#endif
    }
    void progressionPersistsOnServerAndFencesOwnerAndMalformedReplies() {
        Harness h;h.progressionOk=true;
        h.progress={{"player_id",Player},{"balance",1000},{"revision","31"},{"history",QJsonArray{}},
            {"mastery",QJsonObject{{"xp",2000},{"level",5},{"level_xp",200},{"next_level_xp",700}}},
            {"checked_at",QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs)}};
        BackendAccount a;a.setServices(h.services());a.configure("progression-alice");a.activate();h.callback();
        QVERIFY(a.progression()["known"].toBool());QCOMPARE(a.progression()["balance"].toInt(),1000);
        QSignalSpy awards(&a,&BackendAccount::rewardsEarned);
        h.progress["balance"]=1015;h.progress["revision"]="32";
        auto mastery=h.progress["mastery"].toObject();mastery["xp"]=2030;mastery["level_xp"]=230;h.progress["mastery"]=mastery;
        a.refreshProgression(false);QCOMPARE(awards.size(),1);
        a.refreshProgression(false);QCOMPARE(awards.size(),1);
        h.progress["player_id"]="99999999-9999-4999-8999-999999999999";
        a.refreshProgression(false);QCOMPARE(a.progression()["balance"].toInt(),1015);QVERIFY(a.progression()["stale"].toBool());
        h.deferProgression=true;a.refreshProgression(false);auto reply=std::move(h.pendingProgression);
        a.configure("progression-bob");reply(200,h.progress);QVERIFY(!a.progression()["known"].toBool());
        QVERIFY(!QJsonDocument::fromVariant(a.progression()).toJson().contains("web_key"));
    }
    void progressionDoesNotSubmitRaCredentialsWithoutExplicitLink() {
        Harness h;h.progressionOk=true;
        h.progress={{"player_id",Player},{"balance",0},{"revision","0"},{"history",QJsonArray{}},
            {"mastery",QJsonObject{{"xp",0},{"level",1},{"level_xp",0},{"next_level_xp",300}}},
            {"checked_at",QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs)}};
        BackendAccount a;a.setServices(h.services());int sources=0;
        a.rewardSource=[&]{++sources;return QJsonObject{{"username","Tester"},{"web_key",QString(32,'k')},{"games",QJsonArray{1}}};};
        a.configure("consent-alice");a.activate();h.callback();a.refreshProgression();QCOMPARE(sources,0);
        a.activateRewards();QCOMPARE(sources,1);QVERIFY(h.calls.contains("/v1/me/progression/ra/challenge"));
    }
    void fluxerLoginAutomaticallyCreatesSessionWithoutBrowserAndRestoresProfileFirst() {
        Harness h;h.publicProfile["avatar"]=QJsonObject{{"schema",1},{"packRevision",QString(64,'a')}};
        h.publicProfile["needs_name"]=true;h.publicProfile["needs_avatar"]=true;
        h.publicProfile["display_name"]="Fox-123";h.publicProfile["revision"]="1";
        BackendAccount a;auto services=h.services();auto request=services.request;QJsonObject begin,verification;int credentialsRead=0,restores=0;
        services.request=[&](QByteArray m,QString p,QJsonObject b,QByteArray auth,BackendAccount::Reply done){
            if(p=="/v1/auth/login-attempts")begin=b;
            if(p=="/v1/auth/fluxer/session"){verification=b;done(204,{});return;}
            request(m,p,b,auth,std::move(done));
        };
        a.setServices(services);a.socialCredential=[&](QString subject,auto done){++credentialsRead;QCOMPARE(subject,"12345");done("private-fluxer-session");};
        a.restoreProfile=[&](QJsonObject p,auto done){++restores;QCOMPARE(p["display_name"].toString(),"Fox-123");QVERIFY(h.avatars.isEmpty());done(true);};
        a.configure("automatic-new");QVERIFY(a.verifiedSocialPlayer().isEmpty());
        a.setSocialConnection("12345",true);QCOMPARE(a.verifiedSocialPlayer(),Player);
        QCOMPARE(a.loginState(),"connected");QCOMPARE(a.snapshot()["player_id"].toString(),Player);
        QCOMPARE(begin["flow"].toString(),"social");QCOMPARE(begin["expected_subject"].toString(),"12345");QVERIFY(!begin.contains("return_uri"));
        QCOMPARE(verification["fluxer_token"].toString(),"private-fluxer-session");QVERIFY(h.browser.isEmpty());
        QCOMPARE(credentialsRead,1);QCOMPARE(restores,1);QVERIFY(a.onlineProfile()["needsName"].toBool());
        a.setPublicAvatar("automatic-new",QJsonObject{{"packRevision",QString(64,'b')}});QVERIFY(h.avatars.isEmpty());
        a.setSocialConnection("12345",true);QCoreApplication::processEvents();QCOMPARE(credentialsRead,1);
        QVERIFY(!QJsonDocument::fromVariant(a.onlineProfile()).toJson().contains("private-fluxer-session"));
        for(const auto& bytes:h.disk)QVERIFY(!bytes.contains("private-fluxer-session"));
        QCOMPARE(a.actionLabel(),"Sync OctoFox OS profile");a.activate();
        QCOMPARE(a.loginState(),"connected");QCOMPARE(credentialsRead,1);QCOMPARE(restores,2);
        a.setSocialConnection("12345",false);QVERIFY(a.verifiedSocialPlayer().isEmpty());
        a.setSocialConnection("12345",true);QCOMPARE(a.verifiedSocialPlayer(),Player);
    }
    void automaticLoginDropsOldOwnerCredentialAndRetriesTransientFailure() {
        Harness h;BackendAccount a;auto services=h.services();auto request=services.request;int verified=0;
        services.request=[&](QByteArray m,QString p,QJsonObject b,QByteArray auth,BackendAccount::Reply done){
            if(p=="/v1/auth/fluxer/session"){++verified;done(503,{});return;}request(m,p,b,auth,std::move(done));
        };
        a.setServices(services);std::function<void(QByteArray)> pending;
        a.socialCredential=[&](QString,auto done){pending=std::move(done);};
        a.configure("automatic-old");a.setSocialConnection("12345",true);QVERIFY(bool(pending));
        auto old=std::move(pending);a.configure("automatic-other");old("private-session");QCOMPARE(verified,0);
        a.setSocialConnection("12345",true);auto next=std::move(pending);next("private-session");
        QCOMPARE(verified,1);QCOMPARE(a.loginState(),"error");QVERIFY(a.snapshot()["player_id"].toString().isEmpty());
        QTest::qWait(100);QVERIFY(!pending); // Bounded backoff, no tight login loop.
        a.activate();QVERIFY(bool(pending));
    }
    void upgradeWithSavedFluxerSessionAndNoBackendCredentialConnectsAutomatically() {
        Harness h;BackendAccount a;auto services=h.services();auto request=services.request;
        services.request=[&](QByteArray m,QString p,QJsonObject b,QByteArray auth,BackendAccount::Reply done){
            if(p=="/v1/auth/fluxer/session"){done(204,{});return;}request(m,p,b,auth,std::move(done));
        };
        a.setServices(services);a.socialCredential=[](QString,auto done){done("restored-fluxer-session");};
        a.configure("existing-local-profile-after-update");QCOMPARE(a.loginState(),"signed_out");
        QVERIFY(h.disk.isEmpty());a.setSocialConnection("12345",true);
        QCOMPARE(a.loginState(),"connected");QCOMPARE(a.snapshot()["player_id"].toString(),Player);QVERIFY(!h.disk.isEmpty());QVERIFY(h.browser.isEmpty());
    }
    void lostAutomaticClaimRetriesSameProofWithoutCreatingAnotherAttempt_data() {
        QTest::addColumn<bool>("reconnect");QTest::newRow("ordinary retry")<<false;QTest::newRow("Fluxer reconnect after retry elapsed")<<true;
    }
    void lostAutomaticClaimRetriesSameProofWithoutCreatingAnotherAttempt() {
        QFETCH(bool,reconnect);
        Harness h;BackendAccount a;auto services=h.services();auto request=services.request;
        int begins=0,claims=0;QJsonObject first;
        services.request=[&](QByteArray m,QString p,QJsonObject b,QByteArray auth,BackendAccount::Reply done){
            if(p=="/v1/auth/login-attempts")++begins;
            if(p=="/v1/auth/fluxer/session"){done(204,{});return;}
            if(p=="/v1/auth/login-attempts/claim") {
                ++claims;if(claims==1){first=b;done(0,{});return;}
                QCOMPARE(b,first);
            }
            request(m,p,b,auth,std::move(done));
        };
        a.setServices(services);a.socialCredential=[](QString,auto done){done("restored-fluxer-session");};
        a.configure("lost-claim-response");a.setSocialConnection("12345",true);
        QCOMPARE(a.loginState(),"claiming");QCOMPARE(begins,1);QCOMPARE(claims,1);
        if(reconnect){a.setSocialConnection("12345",false);QTest::qWait(2300);QCOMPARE(claims,1);a.setSocialConnection("12345",true);}
        QTRY_COMPARE_WITH_TIMEOUT(a.loginState(),"connected",4500);
        QCOMPARE(begins,1);QCOMPARE(claims,2);QCOMPARE(a.snapshot()["player_id"].toString(),Player);
    }
    void fluxerReconnectDoesNotDuplicateAnInFlightClaim() {
        Harness h;h.deferClaim=true;BackendAccount a;auto services=h.services();auto request=services.request;int claims=0;
        services.request=[&](QByteArray m,QString p,QJsonObject b,QByteArray auth,BackendAccount::Reply done){
            if(p=="/v1/auth/fluxer/session"){done(204,{});return;}
            if(p=="/v1/auth/login-attempts/claim")++claims;
            request(m,p,b,auth,std::move(done));
        };
        a.setServices(services);a.socialCredential=[](QString,auto done){done("verified-test-session");};
        a.configure("in-flight-claim");a.setSocialConnection("12345",true);QCOMPARE(claims,1);
        auto reply=std::move(h.pending);a.setSocialConnection("12345",false);a.setSocialConnection("12345",true);
        QCOMPARE(claims,1);reply(200,credentials());QCOMPARE(a.loginState(),"connected");
    }
    void nicknameIsServerOwnedAndCannotCommitAcrossAccountSwitch() {
        Harness h;h.publicProfile["revision"]="1";BackendAccount a;auto services=h.services();auto request=services.request;int writes=0;
        services.request=[&](QByteArray m,QString p,QJsonObject b,QByteArray auth,BackendAccount::Reply done){
            if(p=="/v1/me/profile/name") {++writes;h.publicProfile["display_name"]=b["display_name"];h.publicProfile["revision"]="2";done(200,h.publicProfile);return;}
            request(m,p,b,auth,std::move(done));
        };
        a.setServices(services);a.configure("nickname-one");a.activate();h.callback();
        a.editNickname();a.saveNickname("Custom Fox");QCOMPARE(writes,1);QCOMPARE(a.profileIdentity({},"local")["name"].toString(),"Custom Fox");
        a.editNickname();a.configure("nickname-two");a.activate();h.callback();a.saveNickname("Wrong owner");QCOMPARE(writes,1);
    }
    void initTestCase(){QStandardPaths::setTestModeEnabled(true);QCoreApplication::setOrganizationName("TrainerOSAccountTests");QCoreApplication::setApplicationName(QUuid::createUuid().toString(QUuid::Id128));}
    void publicAvatarCoalescesAndFencesOwnerChanges() {
        Harness h;BackendAccount a;a.setServices(h.services());a.configure("alice");a.activate();h.callback();
        const QJsonObject first{{"schema",1},{"packRevision",QString(64,'a')}},second{{"schema",1},{"packRevision",QString(64,'b')}};
        a.setPublicAvatar("other",first);QCOMPARE(h.avatars.size(),0);
        h.deferAvatar=true;a.setPublicAvatar("alice",first);QCOMPARE(h.avatars.size(),0);a.publishSelectedAvatar(first);QCOMPARE(h.avatars.size(),1);
        a.setPublicAvatar("alice",second);QCOMPARE(h.avatars.size(),1);
        auto complete=std::move(h.pendingAvatar);h.deferAvatar=false;complete(200,{});
        QCOMPARE(h.avatars.size(),2);QCOMPARE(h.avatars.last()["avatar"].toObject(),second);
        a.setPublicAvatar("alice",second);a.setPublicAvatar("alice",{});QCOMPARE(h.avatars.size(),2);
        h.deferAvatar=true;a.setPublicAvatar("alice",first);complete=std::move(h.pendingAvatar);
        a.configure("bob");complete(200,{});a.setPublicAvatar("alice",second);QCOMPARE(h.avatars.size(),3);
        QVERIFY(!QJsonDocument(a.snapshot()).toJson().contains("packRevision"));
    }
    void gameFacadeScopesCredentialsAndRejectsArbitraryProxy() {
        Harness h;BackendAccount a;a.setServices(h.services());a.configure("alice");a.activate();h.callback();
        QJsonObject result;int status=0;auto done=[&](int s,QJsonObject r){status=s;result=r;};
        a.playRequest("peer","org.test.game","play.open",{{"ruleset_id","test.v1"}},done);
        QCOMPARE(status,200);QVERIFY(!QJsonDocument(result).toJson().contains("token"));
        QCOMPARE(h.playAuth.last(),QByteArray(43,'a'));
        const QString operation=QUuid::createUuid().toString(QUuid::WithoutBraces);
        a.playRequest("peer","org.test.game","play.create",{{"operation_id",operation},{"payload",QJsonObject{{"mode","individual"}}}},done);
        QCOMPARE(h.playAuth.last(),QByteArray(43,'g'));QCOMPARE(h.playBodies.last()["operation_id"].toString(),operation);
        const int before=h.calls.size();
        a.playRequest("peer","org.test.game","play.proxy",{{"url","https://evil.invalid"}},done);
        QCOMPARE(status,409);QCOMPARE(h.calls.size(),before);
        a.playRequest("other","org.test.game","play.history",{{"operation_id",operation},{"payload",QJsonObject{}}},done);
        QCOMPARE(result["code"].toString(),"play_not_open");
        a.closePlay("peer");QCOMPARE(h.playBodies.last()["action"].toString(),"revoke");
        QCOMPARE(h.playAuth.last(),QByteArray(43,'g'));
    }
    void lateGameGrantIsRevokedAfterDisconnectOrOwnerChange() {
        Harness h;BackendAccount a;a.setServices(h.services());a.configure("alice");a.activate();h.callback();h.deferGrant=true;
        bool delivered=false;a.playRequest("peer","org.test.game","play.open",{{"ruleset_id","test.v1"}},[&](int,QJsonObject){delivered=true;});
        a.closePlay("peer");h.pendingGrant(200,h.grant());QVERIFY(!delivered);
        QCOMPARE(h.playBodies.last()["action"].toString(),"revoke");
        a.playRequest("peer2","org.test.game","play.open",{{"ruleset_id","test.v1"}},[&](int,QJsonObject){delivered=true;});
        a.configure("bob");h.pendingGrant(200,h.grant());QVERIFY(!delivered);
        QCOMPARE(h.playBodies.last()["action"].toString(),"revoke");
    }
    void browserReturnPublishesOnlyIdentityAndLogoutRevokes() {
        Harness h;BackendAccount account;account.setServices(h.services());account.configure("alice");account.setSocialSubject("12345");account.activate();
        QVERIFY(!h.browser.isEmpty());QVERIFY(h.returnUri.host()=="127.0.0.1");
        QVERIFY(h.callback().startsWith("HTTP/1.1 200"));
        QCOMPARE(account.snapshot()["player_id"].toString(),Player);
        QCOMPARE(h.claim["handoff_token"].toString(),QString(43,'h'));
        QVERIFY(h.claim["claim_verifier"].toString().size()==43);
        const auto exposed=QJsonDocument(account.snapshot()).toJson();
        QVERIFY(!exposed.contains("token"));QVERIFY(!exposed.contains("12345"));
        account.activate();QCOMPARE(account.snapshot()["state"].toString(),"signed_out");
        QVERIFY(h.calls.last().startsWith("/v1/auth/sessions/"));
    }
    void invalidHostAndDuplicateQueryCannotClaim() {
        Harness h;BackendAccount account;account.setServices(h.services());account.configure("alice");account.activate();
        h.callback({},"attacker.invalid");QVERIFY(h.claim.isEmpty());
        h.callback("?attempt_id="+Attempt+"&handoff_token="+QString(43,'h')+"&handoff_token="+QString(43,'h'));QVERIFY(h.claim.isEmpty());
        QVERIFY(h.callback().startsWith("HTTP/1.1 200"));QVERIFY(!h.claim.isEmpty());
    }
    void cancelledAndOldOwnerCompletionsCannotPublish() {
        Harness h;h.deferClaim=true;BackendAccount account;account.setServices(h.services());account.configure("alice");account.activate();
        h.callback();QVERIFY(bool(h.pending));account.configure("bob");h.pending(200,credentials());
        QVERIFY(account.snapshot()["player_id"].toString().isEmpty());QVERIFY(h.disk.isEmpty());
        account.activate();account.cancel();QVERIFY(account.snapshot()["player_id"].toString().isEmpty());
    }
    void serverIdentityOverridesLocalNameAndRejectsAnotherUsersPortrait() {
        Harness h;BackendAccount account;account.setServices(h.services());account.configure("local-alice");
        QCOMPARE(account.profileIdentity({},"Offline Alice")["name"].toString(),"Offline Alice");
        QVariantMap social{{"userId","12345"},{"name","Ren updated"},{"state","connected"},
            {"profile",QVariantMap{{"avatar","ren-avatar"}}}};
        QCOMPARE(account.profileIdentity(social,"Offline Alice")["source"].toString(),"fluxer");
        account.activate();h.callback();
        auto identity=account.profileIdentity({},"Offline Alice");
        QCOMPARE(identity["name"].toString(),"Ren");QCOMPARE(identity["playerId"].toString(),Player);
        QCOMPARE(identity["subject"].toString(),"12345");QCOMPARE(identity["source"].toString(),"traineros");
        QCOMPARE(account.profileIdentity(social,"Offline Alice")["name"].toString(),"Ren");
        social["userId"]="99999";social["name"]="Mika";
        identity=account.profileIdentity(social,"Offline Alice");
        QCOMPARE(identity["name"].toString(),"Ren");QVERIFY(identity["avatar"].toString().isEmpty());
        account.configure("another-local-owner");
        QCOMPARE(account.profileIdentity({},"Offline Bob")["name"].toString(),"Offline Bob");
        social["state"]="signed-out";
        QCOMPARE(account.profileIdentity(social,"Offline Bob")["source"].toString(),"local");
    }
    void profileResponseCannotRenameAnotherOwnerOrAccount() {
        Harness h;h.deferProfile=true;BackendAccount account;account.setServices(h.services());account.configure("identity-owner");
        account.activate();h.callback();auto pending=h.pendingProfile;
        pending(200,{{"player_id",Attempt},{"display_name","Wrong player"}});
        QCOMPARE(account.profileIdentity({},"Local")["name"].toString(),"Player");
        account.configure("other-owner");pending(200,h.publicProfile);
        QCOMPARE(account.profileIdentity({},"Other local")["name"].toString(),"Other local");
    }
    void restartRecoversTheSameDurableRefreshOperation() {
        Harness h;
        {BackendAccount account;account.setServices(h.services());account.configure("alice");account.activate();h.callback();QCOMPARE(account.snapshot()["player_id"].toString(),Player);}
        h.loseRefresh=true;
        {BackendAccount account;account.setServices(h.services());account.configure("alice");QVERIFY(account.snapshot()["player_id"].toString().isEmpty());}
        QCOMPARE(h.calls.count("/v1/auth/refresh"),1);
        h.loseRefresh=false;
        {BackendAccount account;account.setServices(h.services());account.configure("alice");QCOMPARE(account.snapshot()["player_id"].toString(),Player);}
        QCOMPARE(h.calls.count("/v1/auth/refresh"),2);QCOMPARE(h.refreshRequests[0],h.refreshRequests[1]);
        for(const auto& bytes:h.disk)QVERIFY(!QJsonDocument::fromJson(bytes).object()["pending"].toBool());
    }
    void offlineRestartKeepsVerifiedServerProfileWithoutGrantingOnlineAccess() {
        Harness h;h.progressionOk=true;
        h.progress={{"player_id",Player},{"balance",100000},{"revision","31"},{"history",QJsonArray{}},
            {"mastery",QJsonObject{{"xp",2000},{"level",5},{"level_xp",200},{"next_level_xp",700}}},
            {"checked_at",QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs)}};
        {BackendAccount a;a.setServices(h.services());a.configure("offline-primary");a.activate();h.callback();}
        h.loseRefresh=true;BackendAccount a;a.setServices(h.services());a.configure("offline-primary");
        const auto profile=a.profileIdentity({},"Local name");
        QCOMPARE(profile["source"].toString(),"traineros");QCOMPARE(profile["playerId"].toString(),Player);
        QCOMPARE(profile["name"].toString(),"Ren");QCOMPARE(profile["subject"].toString(),"12345");
        QVERIFY(a.progression()["known"].toBool());QVERIFY(a.progression()["stale"].toBool());
        QCOMPARE(a.progression()["balance"].toInt(),100000);
        QCOMPARE(a.snapshot()["state"].toString(),"signed_out");
        int status=0;const auto calls=h.calls.size();
        a.playRequest("offline","test.app","play.rules",{},[&](int code,QJsonObject){status=code;});
        QCOMPARE(status,409);QCOMPARE(h.calls.size(),calls);
        a.setSocialSubject("12345");a.setSocialSubject({});
        QCOMPARE(a.profileIdentity({},"Local name")["name"].toString(),"Ren");
        h.loseRefresh=false;a.activate();QCOMPARE(a.snapshot()["player_id"].toString(),Player);
        QVERIFY(!a.progression()["stale"].toBool());
    }
    void offlineProfileRequiresProtectedIdentityAndMatchingPresentationOwner() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("cache-fence");a.activate();h.callback();}
        for(auto i=h.commerceDisk.begin();i!=h.commerceDisk.end();++i) {
            auto value=QJsonDocument::fromJson(i.value()).object();auto profile=value["profile"].toObject();
            profile["player_id"]=Attempt;profile["display_name"]="Other player";value["profile"]=profile;
            i.value()=QJsonDocument(value).toJson();
        }
        h.loseRefresh=true;
        {BackendAccount a;a.setServices(h.services());a.configure("cache-fence");
            QCOMPARE(a.profileIdentity({},"Local")["name"].toString(),"Player");QVERIFY(!a.progression()["known"].toBool());}
        for(auto i=h.disk.begin();i!=h.disk.end();++i) {
            auto value=QJsonDocument::fromJson(i.value()).object();value.remove("identity");i.value()=QJsonDocument(value).toJson();
        }
        BackendAccount a;a.setServices(h.services());a.configure("cache-fence");
        QCOMPARE(a.profileIdentity({},"Local")["source"].toString(),"local");
    }
    void explicitSignOutClearsOfflinePrimaryProfile() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("cache-logout");a.activate();h.callback();a.activate();
            QCOMPARE(a.profileIdentity({},"Local")["source"].toString(),"local");}
        h.loseRefresh=true;BackendAccount a;a.setServices(h.services());a.configure("cache-logout");
        QCOMPARE(a.profileIdentity({},"Local")["name"].toString(),"Local");
    }
    void expiredSessionKeepsAccountPresentationButNotAuthorization() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("cache-expired");a.activate();h.callback();}
        h.refreshStatus=401;BackendAccount a;a.setServices(h.services());a.configure("cache-expired");
        QCOMPARE(a.profileIdentity({},"Local")["name"].toString(),"Ren");
        QVERIFY(a.snapshot()["player_id"].toString().isEmpty());
        a.setSocialSubject("99999");QCOMPARE(a.profileIdentity({},"Local")["source"].toString(),"local");
        a.configure("different-local-owner");QCOMPARE(a.profileIdentity({},"Other")["name"].toString(),"Other");
    }
    void legacyTombstoneDoesNotInventARecoverableCredential() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("legacy");a.activate();h.callback();}
        for(auto i=h.disk.begin();i!=h.disk.end();++i)i.value()="{\"pending\":true}";
        BackendAccount a;a.setServices(h.services());a.configure("legacy");
        QVERIFY(a.detail().contains("interrupted"));QVERIFY(h.refreshRequests.isEmpty());
    }
    void offlineRetryPreservesProofAndSerializesRequests() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("retry");a.activate();h.callback();}
        h.loseRefresh=true;BackendAccount a;a.setServices(h.services());a.configure("retry");
        QCOMPARE(a.actionLabel(),"Retry OctoFox OS connection");
        h.loseRefresh=false;h.deferRefresh=true;a.activate();a.activate();
        QCOMPARE(h.refreshRequests.size(),2);QCOMPARE(h.refreshRequests[0],h.refreshRequests[1]);
        h.pendingRefresh(200,credentials());QCOMPARE(a.snapshot()["player_id"].toString(),Player);
    }
    void transientRefreshFailureRetriesAutomatically() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("automatic");a.activate();h.callback();}
        h.refreshStatus=503;BackendAccount a;a.setServices(h.services());a.configure("automatic");
        h.refreshStatus=200;QTRY_COMPARE_WITH_TIMEOUT(a.snapshot()["player_id"].toString(),Player,3500);
        QCOMPARE(h.refreshRequests.size(),2);QCOMPARE(h.refreshRequests[0],h.refreshRequests[1]);
    }
    void failedTokenPersistenceKeepsRecoverableJournalWithoutRevocation() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("save-retry");a.activate();h.callback();}
        h.deferRefresh=true;BackendAccount a;a.setServices(h.services());a.configure("save-retry");
        h.failStorage=true;h.pendingRefresh(200,credentials());
        QCOMPARE(a.actionLabel(),"Retry OctoFox OS connection");QVERIFY(a.snapshot()["player_id"].toString().isEmpty());
        for(const auto& call:h.calls)QVERIFY(!call.startsWith("/v1/auth/sessions/"));
        h.failStorage=false;h.deferRefresh=false;a.activate();QCOMPARE(a.snapshot()["player_id"].toString(),Player);
        QCOMPARE(h.refreshRequests[0],h.refreshRequests[1]);
    }
    void rejectedRefreshDoesNotLoopOrPublishIdentity() {
        Harness h;
        {BackendAccount a;a.setServices(h.services());a.configure("rejected");a.activate();h.callback();}
        h.refreshStatus=401;BackendAccount a;a.setServices(h.services());a.configure("rejected");
        QVERIFY(a.snapshot()["player_id"].toString().isEmpty());QVERIFY(a.detail().contains("Sign in again"));
        QTest::qWait(2100);QCOMPARE(h.refreshRequests.size(),1);
    }
    void restartRestoresAndSocialChangeInvalidates() {
        Harness h;
        {BackendAccount account;account.setServices(h.services());account.configure("alice");account.activate();h.callback();}
        BackendAccount account;account.setServices(h.services());account.configure("alice");QCOMPARE(account.snapshot()["player_id"].toString(),Player);
        account.setSocialSubject("99999");QVERIFY(account.snapshot()["player_id"].toString().isEmpty());
    }
    void storageFailureNeverPublishesSession() {
        Harness h;h.failStorage=true;BackendAccount account;account.setServices(h.services());account.configure("alice");account.activate();h.callback();
        QVERIFY(account.snapshot()["player_id"].toString().isEmpty());QVERIFY(h.calls.last().startsWith("/v1/auth/sessions/"));
    }
    void expiredAccessDoesNotPretendLogoutRevokedSession() {
        Harness h;BackendAccount account;account.setServices(h.services());account.configure("alice");account.activate();h.callback();
        h.rejectDeleteOnce=true;account.activate();
        QCOMPARE(h.calls.count("/v1/auth/refresh"),1);
        QCOMPARE(account.snapshot()["state"].toString(),"signed_out");
        QCOMPARE(h.calls.count("/v1/auth/sessions/33333333-3333-4333-8333-333333333333"),2);
    }
    void browserCancellationDoesNotClaim() {
        Harness h;BackendAccount account;account.setServices(h.services());account.configure("alice");account.activate();
        h.callback("?attempt_id="+Attempt+"&error=login_cancelled");
        QVERIFY(h.claim.isEmpty());QVERIFY(account.snapshot()["player_id"].toString().isEmpty());
    }
    void delayedVaultWriteRetainsOldOwnerLock() {
        Harness h;std::function<void(bool)> pending;
        auto services=h.services();services.write=[&](QString key,QByteArray bytes,auto done){h.disk[key]=bytes;pending=std::move(done);};
        BackendAccount account;account.setServices(services);account.configure("alice");account.activate();h.callback();
        QVERIFY(bool(pending));account.configure("bob");account.configure("alice");
        QVERIFY(account.detail().contains("another process"));pending(true);pending={};
        QVERIFY(account.snapshot()["player_id"].toString().isEmpty());
    }
    void activeGameGuardPreventsBrowserLaunch() {
        Harness h;BackendAccount account;account.setServices(h.services());account.configure("alice");
        account.loginGuard=[]{return QString("Finish the current game");};account.activate();
        QVERIFY(h.calls.isEmpty());QVERIFY(h.browser.isEmpty());QCOMPARE(account.detail(),"Finish the current game");
    }
};
QTEST_GUILESS_MAIN(BackendAccountTests)
#include "BackendAccountTests.moc"
