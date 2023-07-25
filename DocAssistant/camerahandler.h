#ifndef CAMERAHANDLER_H
#define CAMERAHANDLER_H
#include <QObject>
#include <QCamera>
#include <QVideoSink>
#include <QtQml/qqmlregistration.h>

class camerahandler : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QVideoSink videoOutput READ videoOutput WRITE setVideoOutput NOTIFY videoOutputChanged)
    QML_ELEMENT
public slots:
    void TakePhoto();
};

#endif // CAMERAHANDLER_H
