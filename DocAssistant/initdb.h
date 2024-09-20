#ifndef INITDB_H
#define INITDB_H

#endif // INITDB_H

#include "qlatin1stringview.h"
#include <QSql>

const auto TabFile = QLatin1String(R"(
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

const auto TabCategory  = QLatin1String(R"(
create table TabCategory(
ID int primary key,
Name text,
Info text,
Creationdate datetime)
)");

const auto TabStorage  = QLatin1String(R"(
create table TabStorage(
ID int primary key,
Name text,
Location text,
Info text,
Creationdate datetime)
)");
