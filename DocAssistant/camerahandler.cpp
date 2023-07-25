#include "camerahandler.h"
#include <QCamera>
#include <QImageCapture>
#include <QMediaCaptureSession>
#include <QVideoWidget>
#include <QDebug>
#include <iostream>

using namespace std;
QCamera* mCamera = new QCamera();
QImageCapture* mImagecapture = new QImageCapture();
QMediaCaptureSession* mCameraCapturesession = new QMediaCaptureSession();

camerahandler::camerahandler()
{
    mCameraCapturesession->setCamera(mCamera);
    mCameraCapturesession->setImageCapture(mImagecapture);
    mCamera->start();
}

void takePhoto(){
    qInfo() << "sdfsdofhsdfdsonfndsofnosdosnfonosd";
}
