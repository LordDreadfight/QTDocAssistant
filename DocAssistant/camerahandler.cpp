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
    setCamera(QMediaDevices::defaultVideoInput());
}

void camerahandler::setCamera(const QCameraDevice &cameraDevice)
{
    m_camera.reset(new QCamera(cameraDevice));
    m_captureSession.setCamera(m_camera.data());

    connect(m_camera.data(), &QCamera::activeChanged, this, &Camera::updateCameraActive);
    connect(m_camera.data(), &QCamera::errorOccurred, this, &Camera::displayCameraError);


    m_imageCapture.reset(new QImageCapture);
    m_captureSession.setImageCapture(m_imageCapture.get());
    connect(m_imageCapture.get(), &QImageCapture::readyForCaptureChanged, this,
            &Camera::readyForCapture);
    connect(m_imageCapture.get(), &QImageCapture::imageCaptured, this,
            &Camera::processCapturedImage);
    connect(m_imageCapture.get(), &QImageCapture::imageSaved, this, &Camera::imageSaved);
    connect(m_imageCapture.get(), &QImageCapture::errorOccurred, this,
            &Camera::displayCaptureError);

    m_captureSession.setVideoOutput(ui->viewfinder);

    updateCameraActive(m_camera->isActive());
    updateRecorderState(m_mediaRecorder->recorderState());
    readyForCapture(m_imageCapture->isReadyForCapture());

    updateCaptureMode();

    m_camera->start();
}
