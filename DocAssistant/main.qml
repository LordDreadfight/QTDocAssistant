import QtQuick
import QtQuick.Controls
import QtMultimedia
import Qt.labs.platform

Window {
    width: 540
    height: 1200
    visible: true
    title: "Scanstuff"
    id: root
    property int animationDuration: 100 //specifies how fast the drawr should draw
    Rectangle{
        id: topbar
        color: "#161616"
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top:  parent.top
        width: parent.width
        height: 80
        Row{
            anchors.fill: parent
            spacing: 8
            padding: 8
            Rectangle{
                id:menubutton
                width: height
                height: 64
                radius: 16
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
                    width: 40
                    height: 6
                    color: "#242424"
                    radius: 6
                    anchors {
                        horizontalCenter: menubutton.horizontalCenter
                        topMargin: 16
                        top: menubutton.top
                    }
                }
                Rectangle{
                    id:midItemDrawrBtn
                    width: 40
                    height: 6
                    color: "#242424"
                    radius: 6
                    anchors.centerIn: parent
                }
                Rectangle{
                    id:botItemDrawrBtn
                    width: 40
                    height: 6
                    color: "#242424"
                    radius: 6
                    anchors {
                        horizontalCenter: menubutton.horizontalCenter
                        bottomMargin: 16
                        bottom: menubutton.bottom
                    }
                }
            }
            Text {
                id: title
                text: currentPageTitle()
                font.pointSize: 28
                color: "#32cd32"
                anchors.verticalCenter: parent.verticalCenter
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
            leftMargin: 8
            bottomMargin: 8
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
                m_camera.start()
                m_camera.active = true;
            }
        }
    }
    function customlog(string){
        if(string === null){
            console.log("the string input is empty so i assume everything is fine!");
        }else{
            console.log("String logged:" + string);
        }
    }

    function currentPageTitle(){
        var loader = pageLoader.source
        if(loader == "HomePage.qml"){
            return "Home";
        }else if(loader == "DebugPage.qml"){
            return "Debug";
        }else if(loader == "SettingsPage.qml"){
            return "Settings";
        }else if(loader == "ImportExportPage.qml"){
            return "Import/Export";
        }else if(loader == "AboutPage.qml"){
            return "About";
        }
    }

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
            from: 40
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
            to: 40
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
            MouseArea{
                anchors.fill: parent
                id: grabpushaction
                // this should only make the items below the drawr readonly by capturing ther click action and doing nothing with it. dirty, but practical
            }
            color: "#464646"
            Column{
                spacing: 1
                Rectangle{
                    id: drawrHomePageBtn
                    width: drawr.width
                    height: 40
                    color: "#323232"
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
                        x: 10
                        y: parent.height/4
                        color: "#32cd32"
                        text: "Home"
                        elide: Text.ElideLeft
                    }
                }
                Rectangle{
                    id: drawrImportExportPageBtn
                    width: drawr.width
                    height: 40
                    color: "#323232"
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
                        x: 10
                        y: parent.height/4
                        color: "#32cd32"
                        text: "Import/Export"
                        elide: Text.ElideLeft
                    }
                }
                Rectangle{
                    id: drawrSettingsPageBtn
                    width: drawr.width
                    height: 40
                    color: "#323232"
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
                        x: 10
                        y: parent.height/4
                        color: "#32cd32"
                        text: "Settings"
                        elide: Text.ElideLeft
                    }
                }
                Rectangle{
                    id: drawrAboutPageBtn
                    width: drawr.width
                    height: 40
                    color: "#323232"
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
                        x: 10
                        y: parent.height/4
                        color: "#32cd32"
                        text: "About"
                        elide: Text.ElideLeft
                    }
                }
                Rectangle{
                    id: drawrDebugPageBtn
                    width: drawr.width
                    height: 40
                    color: "#323232"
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
                        x: 10
                        y: parent.height/4
                        color: "#32cd32"
                        text: "Debug"
                        elide: Text.ElideLeft
                    }
                }
            }
        }
    }
    CaptureSession{
        camera: Camera{
            id: m_camera
            focusMode: Camera.FocusModeAuto

        }
        videoOutput: viewfinder
        imageCapture: ImageCapture{
            id: m_imageCapture
        }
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
                onClicked: {
                    m_imageCapture.captureToFile(StandardPaths.writableLocation(StandardPaths.PicturesLocation) & "/DocAssistant")
                    customlog(StandardPaths.writableLocation(StandardPaths.PicturesLocation) & "/DocAssistant")
                }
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
                    m_camera.active = false;
                    m_camera.stop()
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
