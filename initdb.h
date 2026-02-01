#ifndef INITDB_H
#define INITDB_H

#include <QLatin1StringView>
#include <QtSql>
#include <QObject>

void addFileRecord(QSqlQuery& q, const QString& name, const QString& filetype, const QString& filepath, const QVariant& categoryID, const QString& info,
                   const QString& ocr, QVariant& storageID ,const QDateTime& creationdate)
{
    q.addBindValue(name);
    q.addBindValue(filetype);
    q.addBindValue(filepath);
    q.addBindValue(categoryID);
    q.addBindValue(info);
    q.addBindValue(ocr);
    q.addBindValue(storageID);
    q.addBindValue(creationdate);
    q.exec();
}

QVariant addCategory(QSqlQuery &q, const QString &name, const QString& info, const QDateTime& creationdate)
{
    q.addBindValue(name);
    q.addBindValue(info);
    q.addBindValue(creationdate);
    q.exec();
    return q.lastInsertId();
}
QVariant addStorage(QSqlQuery &q, const QString &name, const QString& info, const QDateTime& creationdate)
{
    q.addBindValue(name);
    q.addBindValue(info);
    q.addBindValue(creationdate);
    q.exec();
    return q.lastInsertId();
}

const auto TabFile_SQL = QLatin1String(R"(
create table TabFile(
ID int primary key,
Name text,
Filetype text,
Filepath text,
CategoryID int,
Info string,
OCR string,
StorageID int,
Creationdate datetime)
)");

const auto TabCategory_SQL  = QLatin1String(R"(
create table TabCategory(
ID int primary key,
Name text,
Info text,
Creationdate datetime)
)");

const auto TabStorage_SQL  = QLatin1String(R"(
create table TabStorage(
ID int primary key,
Name text,
Location text,
Info text,
Creationdate datetime)
)");


QSqlError initdb(){
    QSqlDatabase db = QSqlDatabase::addDatabase("QSQLITE");
    db.setDatabaseName(":memory:");

    if (!db.open())
        return db.lastError();

    QStringList tables = db.tables();
    if (tables.contains("TabStorage", Qt::CaseInsensitive)
        && tables.contains("TabCategory", Qt::CaseInsensitive)
        && tables.contains("TabFile", Qt::CaseInsensitive))
        return QSqlError();

    QSqlQuery q;
    if (!q.exec(TabFile_SQL))
        return q.lastError();
    if (!q.exec(TabCategory_SQL))
        return q.lastError();
    if (!q.exec(TabStorage_SQL))
        return q.lastError();

    return QSqlError();
}
#endif // INITDB_H
