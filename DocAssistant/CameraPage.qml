import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtMultimedia
Item{
    CaptureSession {
        id: captureSession
        camera: Camera {
            id: camera
        }
        imageCapture: ImageCapture {
            // Configure the image capture component
            onErrorOccurred: function(requestId, error, message) {
                console.log("Error occurred", requestId, error, message);
            }
            onImageCaptured: function(requestId, previewImage) {
                console.log("Image captured", requestId, previewImage);
            }
            onImageSaved: function(requestId, path) {
                console.log("Image saved", requestId, path);
            }
        }
        videoOutput: viewfinder
    }
    function startCamera(){
        camera.start()
    }

    Item{
        anchors.fill: parent
        Rectangle{
            id: bg
            color: "black"
            anchors.fill: parent
            z: -1
        }
        VideoOutput{
            id: viewfinder
            anchors.fill: parent
            visible: true
        }
        Rectangle {
            id: exitBtn
            radius: 20
            height: width
            width: 40
            color: "red"
            anchors {
                right: parent.right
                top: parent.top
                topMargin: 10
                rightMargin: 10
            }
            MouseArea{
                anchors.fill: parent
                onEntered: parent.color="firebrick"
                onExited: parent.color="red"
                onClicked: {

                }
            }
            Rectangle{
                color: "#fff"
                rotation: 45
                width: 30
                height: 6
                anchors.centerIn: parent
                radius: 6
            }
            Rectangle{
                color: "#fff"
                rotation: -45
                width: 30
                height: 6
                anchors.centerIn: parent
                radius: 6
            }
        }
        Rectangle{
            id: shutterBtn
            height: width
            width: 80
            radius: 40
            color: "#32cd32"
            anchors {
                horizontalCenter: parent.horizontalCenter
                bottom: parent.bottom
                bottomMargin: 10
            }
            MouseArea{
                anchors.fill: parent
                onEntered: parent.color="#00ff00"
                onExited: parent.color="#32cd32"
                onClicked: {
                    var patientDbPath = Qt.standardPaths.writableLocation(Qt.standardPaths.AppLocalDataLocation);
                    if (patientDbPath !== "") {
                        patientDbPath += "/image.jpg";
                        captureSession.imageCapture.captureToFile(patientDbPath);
                    } else {
                        console.log("Could not obtain writable location.");
                    }
                }
            }
        }
    }
}

