#pragma once
#include "core/input/Action.h"
#include "platform/files/FilesService.h"
#include <QSet>
namespace trainer {
class FilesController final : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantMap leftView READ leftView NOTIFY changed)
    Q_PROPERTY(QVariantMap rightView READ rightView NOTIFY changed)
    Q_PROPERTY(QVariantList leftRows READ leftRows NOTIFY rowsChanged)
    Q_PROPERTY(QVariantList rightRows READ rightRows NOTIFY rowsChanged)
    Q_PROPERTY(QVariantList rows READ rows NOTIFY rowsChanged)
    Q_PROPERTY(bool desktopPlaces READ desktopPlaces WRITE setDesktopPlaces)
    Q_PROPERTY(QVariantList places READ places NOTIFY changed)
    Q_PROPERTY(QVariantList breadcrumbs READ breadcrumbs NOTIFY changed)
    Q_PROPERTY(QVariantList controls READ controls NOTIFY changed)
    Q_PROPERTY(QVariantList menu READ menu NOTIFY changed)
    Q_PROPERTY(QVariantMap view READ view NOTIFY changed)
    Q_PROPERTY(QVariantMap dialog READ dialog NOTIFY changed)
public:
    explicit FilesController(QObject* parent=nullptr);
    QVariantList rows() const;
    QVariantList places() const{return places_;}
    QVariantList breadcrumbs() const;
    QVariantList controls() const;
    QVariantList menu() const;
    QVariantMap view() const;
    QVariantMap dialog() const{return dialog_;}
    FilesService* service(){return &service_;}
    bool modal() const{return !dialog_.isEmpty();}
    bool menuOpen() const{return menuOpen_;}
    void configure(const QString& directory,const QString& owner);
    bool desktopPlaces() const { return desktopPlaces_; }
    void setDesktopPlaces(bool value);
    Q_INVOKABLE void toggleSelection(int index);
    Q_INVOKABLE void copyInto(int source, int directory);
    QVariantMap leftView() const { return paneView(0); }
    QVariantMap rightView() const { return paneView(1); }
    QVariantList leftRows() const { return panes_[0].rows_; }
    QVariantList rightRows() const { return panes_[1].rows_; }
    Q_INVOKABLE void activatePane(int side);
    Q_INVOKABLE void setLayout(int sidebar, double ratio);
    Q_INVOKABLE void setSearch(const QString& query);
    Q_INVOKABLE void sortBy(const QString& column);
    Q_INVOKABLE void pick(int index, bool toggle, bool range);
    Q_INVOKABLE void itemCommand(const QString& action);
    Q_INVOKABLE void transfer(bool move, int source, int side, int folder);
    void enter();
    void leave();
    void dispatch(Action);
    void applyText(const QString&);
    Q_INVOKABLE void navigate(QString url);
    Q_INVOKABLE void activate(int index);
    Q_INVOKABLE void select(int index);
    Q_INVOKABLE void context(int index=-1,bool pointer=false);
    Q_INVOKABLE void command(const QString& action);
    Q_INVOKABLE void answer(int index);
    Q_INVOKABLE void hideControls(bool hide);
    Q_INVOKABLE void focus(const QString& area,int index);
    Q_INVOKABLE void setColumns(int columns);
Q_SIGNALS:
    void changed();
    void rowsChanged();
    void textRequested(QString title,QString initial,int limit);
    void openRequested(QString url);
    void scrollRequested(int direction);
private:
    void load(const QString& url);
    struct Pane {
        QVariantList entries_, rows_;
        QString url_, query_, error_, sort_="name";
        QStringList history_;
        QSet<QString> selected_;
        int historyIndex_=-1, index_=0, anchor_=-1;
        bool busy_=false, grid_=true, hidden_=false, descending_=false;
    };
    Pane panes_[2];
    int active_=0, sidebar_=192;
    double ratio_=0.5;
    bool dual_=false, system_=false, entered_=false;
    QStringList bookmarks_;
    FilesService rightListing_;
    FilesService& listing(int side) { return side ? rightListing_ : service_; }
    Pane& pane() { return panes_[active_]; }
    const Pane& pane() const { return panes_[active_]; }
    QVariantMap paneView(int side) const;
    void restore();
    void refresh(int side);
    void rebuild(Pane& p);
    void rebuild() { rebuild(pane()); }
    void persist();
    QStringList selectedUrls() const;
    bool operation(QString op,QStringList sources,QString destination={});
    void refreshPlaces();
    bool desktopPlaces_=false;
    FilesService service_;
    QVariantList places_;
    void publishRows();
    QString owner_,preferences_,area_="files",textAction_,textBase_,menuUrl_;
    QStringList clipboard_,pendingSources_;
    QVariantMap dialog_;
    QString pendingOperation_,pendingDestination_;
    int placeIndex_=0,controlIndex_=0,menuIndex_=0,dialogIndex_=0,columns_=5;
    bool pointerGroup_=false;
    bool controls_=true,menuOpen_=false,cut_=false;
    QSet<QString> finished_;
};
}
