import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtMultimedia
import camhan
Window {
    width: 540
    height: 1200
    visible: true
    title: "Scanstuff"
    id: root

    Rectangle{
        id: topbar
        color: "#161616"
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top:  parent.top
        width: parent.width
        height: parent.height/12
        Row{
            anchors.fill: parent
            padding: 10
            spacing: 10
            Rectangle{
                id:menubutton
                width: height
                height: parent.height -20
                radius: parent.height/6
                color: "#323232"
                MouseArea{
                    anchors.fill: parent
                    onEntered: parent.color="#464646"
                    onExited: parent.color="#323232"
                    onClicked: {
                        if(drawr.width === 0){
                            drawrBtnOpenAnimation.start()
                            drawrOpenAnimation.start()
                        }else{
                            drawrBtnCloseAnimation.start()
                            drawrCloseAnimation.start()
                        }

                    }
                }
                Rectangle{
                    id:topItemDrawrBtn
                    width: parent.height -15
                    height: 6
                    color: "#242424"
                    radius: 6
                    anchors {
                        horizontalCenter: menubutton.horizontalCenter
                        topMargin: 10
                        top: menubutton.top
                    }
                }
                Rectangle{
                    id:midItemDrawrBtn
                    width: parent.height -15
                    height: 6
                    color: "#242424"
                    radius: 6
                    anchors.centerIn: parent
                }
                Rectangle{
                    id:botItemDrawrBtn
                    width: parent.height -15
                    height: 6
                    color: "#242424"
                    radius: 6
                    anchors {
                        horizontalCenter: menubutton.horizontalCenter
                        bottomMargin: 10
                        bottom: menubutton.bottom
                    }
                }
            }
            Text{
                text: pageLoader.source
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: parent.height /2
                color:  "#32cd32"
            }
        }
    }
    Loader{
        id: pageLoader
        source: "HomePage.qml"
        anchors.top: topbar.bottom
        width: parent.width
        height: parent.height - topbar.height
    }
    Rectangle{
        width: height
        height: 60
        radius: 30
        anchors {
            leftMargin: 10
            bottomMargin: 10
            bottom: parent.bottom
            left: parent.left
        }
        color: "#32cd32"
        id: openCamBtn
        visible: pageLoader.source == "HomePage.qml"
        Item{
            anchors.fill: parent
            Rectangle{
                id: foo
                anchors.centerIn: parent
                width: 40
                height: 25
                color: "#000"
                radius: 5
                Rectangle{
                    width: height
                    height: 12
                    radius: 6
                    color: "#32cd32"
                    anchors.centerIn: parent
                }
                Rectangle{
                    width: 2*height
                    height: 2
                    radius: 2
                    color: "#32cd32"
                    anchors {
                        rightMargin: 5
                        right: foo.right
                        bottom: foo.top
                        bottomMargin: -5
                    }

                }
            }
            Rectangle{
                width: 10
                height: 10
                radius: 3
                color: "#000"
                anchors {
                    leftMargin: 7
                    left: foo.left
                    bottom: foo.top
                    bottomMargin: -5
                }
            }
        }
        MouseArea{
            anchors.fill: parent
            onEntered: parent.color="#00ff00"
            onExited: parent.color="#32cd32"
            onClicked: {
                cameraPreview_s.visible = true
                camera.start()
            }
        }
    }
    function logSumStuff(megastring){
        if(megastring === null){
            console.log("the string input is empty so i assume everything is fine!");
        }else{
            console.log("Stuff logged:" + megastring);
        }

    }
    property int animationDuration: 0
    ParallelAnimation{
        id: drawrBtnOpenAnimation
        RotationAnimation{
            target: topItemDrawrBtn
            from: 0
            to: -45
            duration: animationDuration
        }
        PropertyAnimation{
            target: midItemDrawrBtn
            property: "width"
            from: menubutton.height -15
            to: 0
            duration: animationDuration
        }
        RotationAnimation{
            target: botItemDrawrBtn
            from: 0
            to: 45
            duration: animationDuration
        }
    }
    ParallelAnimation{
        id: drawrBtnCloseAnimation
        RotationAnimation{
            target: topItemDrawrBtn
            to: 0
            from: -45
            duration: animationDuration
        }
        PropertyAnimation{
            target: midItemDrawrBtn
            property: "width"
            to: menubutton.height -15
            from: 0
            duration: animationDuration

        }
        RotationAnimation{
            target: botItemDrawrBtn
            to: 0
            from: 45
            duration: animationDuration
        }
    }
    PropertyAnimation{
        id: drawrOpenAnimation
        target: drawr
        property: "width"
        from: 0
        to: drawrContainer.width * 2/3
        duration: animationDuration
    }
    PropertyAnimation{
        id: drawrCloseAnimation
        target: drawr
        property: "width"
        from: drawrContainer.width * 2/3
        to: 0
        duration: animationDuration
    }
    Item{
        id: drawrContainer
        anchors.fill: parent
        Rectangle{
            id: drawr
            width: 0
            height: parent.height - topbar.height
            anchors {
                left: drawrContainer.left
                bottom: drawrContainer.bottom
            }
            color: "#464646"
            Column{
                anchors.fill: parent
                Rectangle{
                    id: drawrHomePageBtn
                    width: parent.width
                    height: 50
                    color: "#323232"
                    anchors{
                        horizontalCenter: drawr.horizontalCenter
                        bottomMargin: 2
                    }
                    MouseArea{
                        anchors.fill: parent
                        onClicked: {
                            if(pageLoader.source != "HomePage.qml"){
                                pageLoader.source = "HomePage.qml"
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                            }else
                            {
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                                console.log("chosen menuButtonPage already open");
                            }
                        }
                    }
                    Text{
                        width: parent.width
                        anchors.centerIn: parent
                        color: "#32cd32"
                        text: "Home"
                        elide: Text.ElideRight
                    }
                }
                Rectangle{
                    id: drawrImportExportPageBtn
                    width: parent.width
                    height: 50
                    color: "#323232"
                    anchors{
                        horizontalCenter: drawr.horizontalCenter
                        bottomMargin: 2
                    }
                    MouseArea{
                        anchors.fill: parent
                        onClicked: {
                            if(pageLoader.source != "ImportExportPage.qml"){
                                pageLoader.source = "ImportExportPage.qml"
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                            }else
                            {
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                                console.log("chosen menuButtonPage already open");
                            }
                        }
                    }
                    Text{
                        width: parent.width
                        anchors.centerIn: parent
                        color: "#32cd32"
                        text: "Import/Export"
                        elide: Text.ElideRight
                    }

                }
                Rectangle{
                    id: drawrSettingsPageBtn
                    width: parent.width
                    height: 50
                    color: "#323232"
                    anchors{
                        horizontalCenter: drawr.horizontalCenter
                        bottomMargin: 2
                    }
                    MouseArea{
                        anchors.fill: parent
                        onClicked: {
                            if(pageLoader.source != "SettingsPage.qml"){
                                pageLoader.source = "SettingsPage.qml"
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                            }else
                            {
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                                console.log("chosen menuButtonPage already open");
                            }
                        }
                    }
                    Text{
                        width: parent.width
                        anchors.centerIn: parent
                        color: "#32cd32"
                        text: "Settings"
                        elide: Text.ElideRight
                    }
                }
                Rectangle{
                    id: drawrAboutPageBtn
                    width: parent.width
                    height: 50
                    color: "#323232"
                    anchors{
                        horizontalCenter: drawr.horizontalCenter
                        bottomMargin: 2
                    }
                    MouseArea{
                        anchors.fill: parent
                        onClicked: {
                            if(pageLoader.source != "AboutPage.qml"){
                                pageLoader.source = "AboutPage.qml"
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                            }else
                            {
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                                console.log("chosen menuButtonPage already open");
                            }
                        }
                    }
                    Text{
                        width: parent.width
                        anchors.centerIn: parent
                        color: "#32cd32"
                        text: "About"
                        elide: Text.ElideRight
                    }
                }
                Rectangle{
                    id: drawrDebugPageBtn
                    width: parent.width
                    height: 50
                    color: "#323232"
                    anchors{
                        horizontalCenter: drawr.horizontalCenter
                        bottomMargin: 2
                    }
                    MouseArea{
                        anchors.fill: parent
                        onClicked: {
                            if(pageLoader.source != "DebugPage.qml"){
                                pageLoader.source = "DebugPage.qml"
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                            }
                            else
                            {
                                drawrBtnCloseAnimation.start()
                                drawrCloseAnimation.start()
                                console.log("chosen menuButtonPage already open");
                            }
                        }
                    }
                    Text{
                        width: parent.width
                        anchors.centerIn: parent
                        color: "#32cd32"
                        text: "Debug"
                        elide: Text.ElideRight
                    }
                }
            }
        }
    }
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
    Item{
        id: cameraPreview_s
        visible: false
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
                onClicked: CameraHandler.takePhoto()
            }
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
                    cameraPreview_s.visible = false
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
    }
}
