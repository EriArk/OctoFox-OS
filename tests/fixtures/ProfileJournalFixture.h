#pragma once
#include "core/repository/LibraryRepository.h"
#include <QDir>
#include <QUrl>

// Only installed by --online-smoke-test for the journal or desktop panel scenarios.
class ProfileJournalFixture final : public trainer::LibraryRepository {
    trainer::MockLibraryRepository base;
    const QStringList games{"Ship Home","Micro Rally","Octo Golf","Bazaar"};
    const QStringList paths{"egregore/13-island-seas","rally/26-pack","golf/23-island","bazaar/20-festival-park",
        "ship/01-saucer","rally/27-quarry","golf/24-aim","bazaar/21-toy-gallery",
        "egregore/08-veil-ray","rally/28-driver","golf/25-cup","bazaar/22-wanage"};
    QString key(int i) const { return QString("journal-%1").arg(i%4); }
    QDateTime start(int i) const { return QDateTime(QDate(2026,12,12).addDays(-i/4),QTime(19-i%4*3,12+i)); }
public:
    bool editable() const override { return qEnvironmentVariableIsSet("TRAINEROS_POINTER_SMOKE"); }
    QList<trainer::World> worlds() const override { return base.worlds(); }
    QList<trainer::ResumePoint> resumePoints() const override { return base.resumePoints(); }
    trainer::HomeSnapshot home() const override { return base.home(); }
    QList<trainer::Adventure> adventures() const override {
        auto result=base.adventures();
        for(int i=0;i<games.size();++i) {
            trainer::Adventure game{key(i),"journal",games[i],"builtin"};
            if(qEnvironmentVariableIsSet("TRAINEROS_POINTER_SMOKE")) { game.domain="generic";game.platformId="pc"; }
            result.append(game);
        }
        return result;
    }
    trainer::PlayerHistory playerHistory() const override {
        trainer::PlayerHistory out;
        out.sessionCount=18;out.gamesPlayed=4;
        for(int i=0;i<paths.size();++i) {
            const auto seconds=3780-207*i;
            out.sessions.append({key(i)+"-"+QString::number(i),key(i),start(i),start(i).addSecs(seconds),
                seconds,trainer::PlaySessionOutcome::Returned});
        }
        // The remaining six sessions are outside the visible history window.
        out.recordedSeconds=43140;
        return out;
    }
    QList<trainer::PlaySession> recentSessions() const override {
        return playerHistory().sessions;
    }
    std::optional<trainer::AdventureRegistration> registration(const QString& id) const override {
        for(const auto& game:adventures()) if(game.id==id && id.startsWith("journal-"))
            return trainer::AdventureRegistration{game};
        return {};
    }
    QVariantMap artwork(const QString& id) const override {
        for(int i=0;i<games.size();++i) if(key(i)==id)
            return {{"favorite",i!=2},{"cover",screenMedia()->at(i).toMap()["source"]}};
        return {};
    }
    std::optional<QVariantList> screenMedia() const override {
        QVariantList result;
        const auto folder=qEnvironmentVariable("TRAINEROS_JOURNAL_IMAGES");
        for(int i=0;i<paths.size();++i) {
            const auto at=start(i).addSecs(300);
            const QString source=folder.isEmpty()?QString("qrc:/bazaar/harbor.png"):
                QUrl::fromLocalFile(QDir(folder).filePath(paths[i]+".jpg")).toString();
            result.append(QVariantMap{{"id",QString::number(i)},{"source",source},{"adventure",key(i)},{"game",games[i%4]},
                {"capturedAt",at},{"clock",at.toString("HH:mm")},{"day",at.toString("dd MMM yyyy")},{"favorite",i==11},
                {"kind",i<8?"photo":"exit"},{"ratio",16./9.},{"caption",games[i%4]+"  ·  "+at.toString("dd MMM yyyy · HH:mm")+(i<8?"  ·  Photo":"  ·  Exit")}});
        }
        return result;
    }
};
