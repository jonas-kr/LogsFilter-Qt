#ifndef LOGSFILTER_H
#define LOGSFILTER_H

#include <QObject>
#include <QUrl>
#include <QFileInfo>
#include <QDebug>
#include <QtQml/qqmlregistration.h>

class LogsFilter : public QObject
{
    Q_OBJECT
    QML_SINGLETON
    QML_ELEMENT

    Q_PROPERTY(QString filePath READ getFilePath WRITE setFilePath NOTIFY filePathChanged)
    Q_PROPERTY(QString filteredLogs READ getFilteredLogs NOTIFY filteredLogsChanged )
    Q_PROPERTY(QString fileName READ getFileName NOTIFY fileNameChanged)


public:
    explicit LogsFilter(QObject *parent = nullptr);

    Q_INVOKABLE void searchLogs(const QString& type);
    const QString getFileName();

    QString getFilteredLogs();
    QString getFilePath();

    void setFilePath(const QString& filePath);

    void testClass();

signals:
    void filePathChanged();
    void fileNameChanged();
    void filteredLogsChanged();


private:
    QString m_filteredLogs;
    QString m_filePath;

};

#endif // LOGSFILTER_H
