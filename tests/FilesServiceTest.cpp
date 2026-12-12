#include "platform/files/FilesService.h"
#include "features/files/FilesController.h"
#include <QtTest>
#include <QTemporaryDir>
#include <QFile>
#include <QDir>
#include <QUrl>
using namespace trainer;
namespace {
QString uri(const QString& p){return QUrl::fromLocalFile(p).toString();}
void write(const QString& p,const QByteArray& data){QFile f(p);QVERIFY(f.open(QIODevice::WriteOnly));QCOMPARE(f.write(data),data.size());}
QByteArray read(const QString& p){QFile f(p);if(!f.open(QIODevice::ReadOnly))return {};return f.readAll();}
QVariantMap last(FilesService& service){return service.tasks().last().toMap();}
}
class FilesServiceTest:public QObject {
    Q_OBJECT
private Q_SLOTS:
    void desktopDualTransfer(){
        QTemporaryDir dir;
        const auto left=dir.filePath("left"),right=dir.filePath("right");
        QVERIFY(QDir().mkdir(left));QVERIFY(QDir().mkdir(right));
        write(left+"/a.txt","copy");write(left+"/b.txt","move");
        FilesController flow;
        if(!flow.service()->available())QSKIP("Linux libfm backend required");
        flow.setDesktopPlaces(true);
        flow.navigate(uri(left));QTRY_COMPARE(flow.rows().size(),2);
        flow.pick(0,false,false);flow.itemCommand("copy");
        flow.command("dual");flow.activatePane(1);
        flow.navigate(uri(right));QTRY_VERIFY(!flow.view()["busy"].toBool());
        QVERIFY(flow.rows().isEmpty());
        QCOMPARE(flow.leftView()["selected"].toInt(),1);
        flow.command("paste");
        QTRY_COMPARE(flow.rightRows().size(),1);
        QCOMPARE(read(right+"/a.txt"),QByteArray("copy"));
        flow.pick(0,false,false);
        flow.activatePane(0);flow.command("dual");flow.command("dual");
        QTRY_VERIFY(!flow.rightView()["busy"].toBool());
        QCOMPARE(flow.rightView()["selected"].toInt(),1);
        flow.transfer(true,1,1,-1);
        QTRY_COMPARE(flow.rightRows().size(),2);
        QTRY_COMPARE(flow.leftRows().size(),1);
        QCOMPARE(read(right+"/b.txt"),QByteArray("move"));
        QVERIFY(!QFile::exists(left+"/b.txt"));
        QCOMPARE(flow.service()->tasks().size(),2);
        flow.activatePane(1);flow.command("back");
        QTRY_COMPARE(flow.rows().size(),1);
        QCOMPARE(flow.view()["url"].toString(),uri(left));
        flow.command("forward");QTRY_COMPARE(flow.rows().size(),2);
        QCOMPARE(flow.view()["url"].toString(),uri(right));
    }
    void rejectUnsafeDesktopDrops(){
        QTemporaryDir dir;
        const auto root=dir.filePath("root"),child=root+"/child",alias=dir.filePath("alias");
        QVERIFY(QDir().mkpath(child));
        QVERIFY(QFile::link(child,alias));
        FilesController flow;
        flow.setDesktopPlaces(true);
        flow.navigate(uri(root));QTRY_COMPARE(flow.rows().size(),1);
        flow.command("dual");QTRY_VERIFY(!flow.rightView()["busy"].toBool());
        flow.transfer(false,0,1,-1);
        QVERIFY(!flow.view()["error"].toString().isEmpty());
        flow.activatePane(1);flow.navigate(uri(alias));QTRY_VERIFY(!flow.view()["busy"].toBool());
        flow.activatePane(0);flow.transfer(true,0,1,-1);
        QVERIFY(!flow.view()["error"].toString().isEmpty());
        QVERIFY(QDir().rmdir(child));flow.transfer(false,0,1,-1);
        QVERIFY(flow.service()->tasks().isEmpty());
    }
    void desktopProfileAndSelection(){
        QTemporaryDir dir;
        const auto folder=dir.filePath("docs");
        QVERIFY(QDir().mkdir(folder));
        write(folder+"/a.txt","123");write(folder+"/b.txt","1");write(folder+"/c.txt","12");
        FilesController flow;flow.configure(dir.path(),"alice");
        flow.navigate(uri(dir.path()));flow.command("view");
        flow.setDesktopPlaces(true);flow.navigate(uri(folder));
        QTRY_COMPARE(flow.rows().size(),3);
        flow.command("bookmark");flow.sortBy("size");
        QCOMPARE(flow.rows().first().toMap()["name"].toString(),"b.txt");
        flow.pick(0,false,false);flow.pick(2,false,true);
        QCOMPARE(flow.view()["selected"].toInt(),3);
        flow.setSearch("a.");QCOMPARE(flow.view()["selected"].toInt(),1);
        flow.setSearch("");flow.command("dual");flow.setLayout(225,.4);
        flow.configure(dir.path(),"bob");QVERIFY(!flow.view()["dual"].toBool());
        flow.configure(dir.path(),"alice");
        QVERIFY(flow.view()["dual"].toBool());QVERIFY(flow.view()["bookmarked"].toBool());
        QCOMPARE(flow.view()["sidebar"].toInt(),225);
        QCOMPARE(flow.view()["url"].toString(),uri(folder));
        QCOMPARE(flow.view()["sort"].toString(),"size");
        flow.setDesktopPlaces(false);
        QVERIFY(!flow.view()["dual"].toBool());QVERIFY(!flow.view()["grid"].toBool());
        QCOMPARE(flow.view()["url"].toString(),uri(dir.path()));
    }
    void listingAndLateResults(){
        QTemporaryDir dir;QVERIFY(dir.isValid());QDir().mkdir(dir.path()+"/empty");write(dir.path()+"/имя.txt","hello");
        FilesService service;QSignalSpy spy(&service,&FilesService::listed);service.list(uri(dir.path()));service.list(uri(dir.path()+"/empty"));
        QTRY_VERIFY(!spy.empty());QCOMPARE(spy.last()[0].toString(),uri(dir.path()+"/empty"));QVERIFY(spy.last()[1].toList().isEmpty());QCOMPARE(spy.size(),1);
    }
    void cancelListingDoesNotCancelFileOperations(){
        FilesService service;QTemporaryDir dir;QDir().mkdir(dir.path()+"/target");
        QSignalSpy listed(&service,&FilesService::listed);
        service.list(uri(dir.path()));service.cancelListing();
        QTest::qWait(30);QVERIFY(listed.empty());
        if(!service.available())return;
        write(dir.path()+"/one.txt","new");write(dir.path()+"/target/one.txt","old");
        service.start("copy",{uri(dir.path()+"/one.txt")},uri(dir.path()+"/target"));
        QTRY_VERIFY(!last(service)["question"].toString().isEmpty());
        service.list(uri(dir.path()));service.cancelListing();
        QVERIFY(!last(service)["terminal"].toBool());
        service.answer(last(service)["id"].toString(),"keep");
        QTRY_VERIFY(last(service)["terminal"].toBool());
        QCOMPARE(read(dir.path()+"/target/one.txt"),QByteArray("old"));
        QCOMPARE(read(dir.path()+"/target/one (2).txt"),QByteArray("new"));
    }
    void preparedRowsKeepSortingSelectionAndFiltering(){
        QTemporaryDir dir;QDir().mkdir(dir.path()+"/z-folder");
        write(dir.path()+"/b.txt","abc");write(dir.path()+"/a.txt","def");write(dir.path()+"/.hidden","x");
        FilesController flow;flow.navigate(uri(dir.path()));QTRY_COMPARE(flow.rows().size(),3);
        QCOMPARE(flow.rows()[0].toMap()["name"].toString(),"z-folder");
        QCOMPARE(flow.rows()[1].toMap()["name"].toString(),"a.txt");
        QVERIFY(!flow.rows()[1].toMap()["sizeLabel"].toString().isEmpty());
        flow.context(1);flow.command("select");QVERIFY(flow.rows()[1].toMap()["selected"].toBool());
        flow.activate(2);QVERIFY(flow.rows()[2].toMap()["selected"].toBool());
        flow.dispatch(Action::Back);QVERIFY(!flow.rows()[1].toMap()["selected"].toBool());
        flow.command("search");flow.applyText("b.txt");QCOMPARE(flow.rows().size(),1);
        QCOMPARE(flow.rows()[0].toMap()["name"].toString(),"b.txt");
    }
    void copyAndMove(){
        FilesService service;if(!service.available())QSKIP("Linux libfm backend required");
        QTemporaryDir dir;QDir().mkdir(dir.path()+"/target");write(dir.path()+"/one.txt","contents");
        service.start("copy",{uri(dir.path()+"/one.txt")},uri(dir.path()+"/target"));QTRY_VERIFY(last(service)["terminal"].toBool());QCOMPARE(last(service)["state"].toString(),"done");QCOMPARE(read(dir.path()+"/target/one.txt"),QByteArray("contents"));
        service.start("rename",{uri(dir.path()+"/target/one.txt")},uri(dir.path()+"/target/renamed.txt"));QTRY_VERIFY(last(service)["terminal"].toBool());QVERIFY(!QFile::exists(dir.path()+"/target/one.txt"));QCOMPARE(read(dir.path()+"/target/renamed.txt"),QByteArray("contents"));
    }
    void collision_data(){QTest::addColumn<QString>("answer");QTest::newRow("skip")<<"skip";QTest::newRow("keep")<<"keep";QTest::newRow("replace")<<"replace";QTest::newRow("cancel")<<"cancel";}
    void collision(){
        QFETCH(QString,answer);FilesService service;if(!service.available())QSKIP("Linux libfm backend required");
        QTemporaryDir dir;QDir().mkdir(dir.path()+"/target");write(dir.path()+"/one.txt","new");write(dir.path()+"/target/one.txt","original");
        service.start("copy",{uri(dir.path()+"/one.txt")},uri(dir.path()+"/target"));QTRY_VERIFY(!last(service)["question"].toString().isEmpty());
        QCOMPARE(read(dir.path()+"/target/one.txt"),QByteArray("original"));service.answer(last(service)["id"].toString(),answer);QTRY_VERIFY(last(service)["terminal"].toBool());
        QCOMPARE(read(dir.path()+"/target/one.txt"),answer=="replace"?QByteArray("new"):QByteArray("original"));
        if(answer=="keep")QCOMPARE(read(dir.path()+"/target/one (2).txt"),QByteArray("new"));
        if(answer=="cancel")QCOMPARE(last(service)["state"].toString(),"cancelled");
    }
    void errorDoesNotSucceed(){
        FilesService service;if(!service.available())QSKIP("Linux libfm backend required");QTemporaryDir dir;
        service.start("copy",{uri(dir.path()+"/missing")},uri(dir.path()));QTRY_VERIFY(last(service)["terminal"].toBool());QVERIFY(last(service)["state"]!="done");QVERIFY(!last(service)["subtitle"].toString().isEmpty());
    }
    void closeWithPendingConflict(){
        QTemporaryDir dir;QDir().mkdir(dir.path()+"/target");write(dir.path()+"/one.txt","new");write(dir.path()+"/target/one.txt","original");
        auto service=std::make_unique<FilesService>();if(!service->available())QSKIP("Linux libfm backend required");
        service->start("copy",{uri(dir.path()+"/one.txt")},uri(dir.path()+"/target"));QTRY_VERIFY(!last(*service)["question"].toString().isEmpty());service.reset();QCOMPARE(read(dir.path()+"/target/one.txt"),QByteArray("original"));
    }
    void answeredConflictStaysClosed(){
        FilesController flow;if(!flow.service()->available())QSKIP("Linux libfm backend required");
        QTemporaryDir dir;QDir().mkdir(dir.path()+"/target");write(dir.path()+"/one.txt","new");write(dir.path()+"/target/one.txt","original");
        flow.service()->start("copy",{uri(dir.path()+"/one.txt")},uri(dir.path()+"/target"));QTRY_VERIFY(flow.modal());flow.answer(0);QVERIFY(!flow.modal());
        QTRY_VERIFY(last(*flow.service())["terminal"].toBool());QVERIFY(!flow.modal());QCOMPARE(read(dir.path()+"/target/one.txt"),QByteArray("original"));
    }
    void destructionDoesNotNotifyPartlyDestroyedOwners(){
        int notifications=0;auto service=std::make_unique<FilesService>();QObject receiver;
        QObject::connect(service.get(),&FilesService::changed,&receiver,[&]{++notifications;});
        service.reset();QCOMPARE(notifications,0);
    }
    void deleteNeedsConfirmationAndBadNamesCannotEscape(){
        QTemporaryDir dir;write(dir.path()+"/one.txt","original");FilesController flow;flow.navigate(uri(dir.path()));QTRY_COMPARE(flow.rows().size(),1);flow.context(0);flow.command("delete");QVERIFY(flow.modal());flow.answer(0);QCOMPARE(read(dir.path()+"/one.txt"),QByteArray("original"));
        flow.command("new");flow.applyText("../escape");QVERIFY(!flow.view()["error"].toString().isEmpty());QVERIFY(flow.service()->tasks().isEmpty());
    }
};
QTEST_GUILESS_MAIN(FilesServiceTest)
#include "FilesServiceTest.moc"
