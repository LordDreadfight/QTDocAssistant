#ifndef CAMERAHANDLER_H
#define CAMERAHANDLER_H
#include <QObject>
#include <QCamera>

class camerahandler : public QObject
{
    public:
    camerahandler();
    public slots:
    void takePhoto();
};

#endif // CAMERAHANDLER_H
