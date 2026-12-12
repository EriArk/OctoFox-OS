#pragma once
#include "core/input/Action.h"
#include <QObject>
#include <QVariantList>
#include <QPointer>
#include <QTimer>
#include <QPointF>
#include "features/library/FilePickerController.h"

namespace trainer {
class FilesService;
class BrowserController final : public QObject {
    Q_OBJECT
    Q_PROPERTY(bool available READ available CONSTANT)
    Q_PROPERTY(QObject* profile READ profile NOTIFY profileChanged)
    Q_PROPERTY(QVariantList tabs READ tabs NOTIFY changed)
    Q_PROPERTY(QVariantList bookmarks READ bookmarks NOTIFY changed)
    Q_PROPERTY(QVariantList history READ history NOTIFY changed)
    Q_PROPERTY(QString selected READ selected NOTIFY changed)
    Q_PROPERTY(QString storagePath READ storagePath NOTIFY profileChanged)
    Q_PROPERTY(QVariantList downloads READ downloads NOTIFY downloadsChanged)
    Q_PROPERTY(trainer::FilePickerController* picker READ picker CONSTANT)
    Q_PROPERTY(QVariantMap dialog READ dialog NOTIFY dialogChanged)
public:
    explicit BrowserController(QObject* parent=nullptr);
    ~BrowserController() override;
    bool available() const;
    QObject* profile() const{return profile_;}
    QVariantList tabs() const{return tabs_;}
    QVariantList bookmarks() const{return bookmarks_;}
    QVariantList history() const{return history_;}
    QString selected() const{return selected_;}
    QString storagePath() const{return path_;}
    QVariantList downloads() const;
    FilePickerController* picker(){return &picker_;}
    QVariantMap dialog() const{return dialog_;}
    Q_INVOKABLE int requestDialog(const QString& tab,const QString& kind,const QString& origin,const QString& message,const QString& initial={},const QStringList& types={});
    Q_INVOKABLE void cancelDialog(int id=0);
    Q_INVOKABLE void answerDialog(bool accepted);
    Q_INVOKABLE void editDialogText();
    void configure(const QString& directory,const QString& owner);
    void enter();
    void ensureEngine();
    Q_INVOKABLE void openUrl(const QString& input);
    void dispatch(Action);
    void applyText(const QString&);
    static QString navigationUrl(QString input);
    Q_INVOKABLE QString newTab(QString url=QString());
    Q_INVOKABLE void select(const QString& id);
    Q_INVOKABLE void closeTab(const QString& id);
    Q_INVOKABLE void updateTab(const QString& id,const QString& url,const QString& title,const QString& icon,bool visited=false);
    Q_INVOKABLE bool addBookmark(const QString& address,const QString& title);
    Q_INVOKABLE void toggleBookmark(const QString& url,const QString& title);
    Q_INVOKABLE void removeHistory();
    Q_INVOKABLE void requestAddress(const QString& url);
    Q_INVOKABLE void copyText(const QString& text);
    Q_INVOKABLE void pointerEvent(QObject* item,qreal x,qreal y,int button=0);
    Q_INVOKABLE void wheel(QObject* item,qreal x,qreal y,qreal dx,qreal dy);
    Q_INVOKABLE void editPageField(QObject* surface, bool explicitRequest = true);
    Q_INVOKABLE void stopPageInput();
    void requestPageKeyboard() {if(inputSurface_)editPageField(inputSurface_,true);}
    void commitPageText(const QString& text);
    void pageKey(const QString& action);
    void pageKeyStroke(int key,int modifiers,const QString& text);
    Q_INVOKABLE void controlDownload(const QString& id,const QString& command);
    void moveDownloadBefore(const QString& id,const QString& before);
    void setDownloadDestination(const QString& id,const QString& folder);
    void setFilesService(FilesService* service);
signals:
    void changed();
    void profileChanging();
    void profileChanged();
    void downloadsChanged();
    void dialogChanged();
    void dialogFinished(int id,bool accepted,QStringList values);
    void dialogTextCancelled();
    void commandRequested(QString command);
    void textRequested(QString title,QString text,int limit,bool secret);
    void pageInputRequested(int hints);
    void pageInputEnded();
    void navigateRequested(QString url);
private:
    void finishDialog(bool accepted,const QStringList& values={});
    LocalFileCatalog catalog_;
    FilePickerController picker_{&catalog_};
    QVariantMap dialog_;
    int dialogSerial_=0;
    void persist();
    void persistDownloads();
    void acceptDownload(QObject* request);
    void pumpDownloads();
    void finishDownload(const QString& id);
    struct Download {QString id,name,path,state,error,destination,moveTask,moveTarget; qint64 received=0,total=-1; bool paused=false,queued=false; QPointer<QObject> request;};
    QPointer<FilesService> files_;
    QList<Download> jobs_;
    QVariantList tabs_,bookmarks_,history_;
    QString selected_,path_,owner_,textTarget_;
    QPointer<QObject> profile_,field_;
    QPointer<QObject> inputSurface_;
    bool pageInput_ = false, inputDismissed_ = false;
    int inputHints_ = 0;
    bool validInputTarget() const;
    QTimer saveTimer_,downloadSaveTimer_;
};
}
