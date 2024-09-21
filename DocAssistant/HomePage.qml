import QtQuick
import QtQuick.Controls

Item {
    SwipeView {
        clip: true
        height: 1120; width: 540
        id: view
        currentIndex: 0
        anchors.fill: parent
        Rectangle {
            id: listViewPage
            color: "#363636"
            Component{
                id: listViewModel
                Item{
                    width: 540 ;height: 56
                    Rectangle{
                        color: index % 2 == 0 ? "#363636" : "#424242"
                        anchors.fill: parent
                    }
                    Column{
                        padding: 8
                        Text{text: "Filename: " + Name; color: "#32cd32"; elide: Text.ElideMiddle; width: 290}
                        Text{text: "Filesize: " + Filesize; color: "#32cd32"; elide: Text.ElideMiddle; width: 290}
                    }
                    Rectangle{
                        height: 32
                        width: height
                        radius: height
                        color: "#000"
                    }
                }
            }
            ListView{
                width: parent.width
                height: parent.height
                orientation: ListView.Vertical
                model: testmodel
                delegate: listViewModel
            }
        }
        Rectangle {
            id: detailedPage
            color: "#000"
            Text {
                text: qsTr("secondpage")
                anchors.centerIn: parent
                color: "green"
            }
        }
    }
    PageIndicator {
        id: indicator
        interactive: true
        count: view.count
        currentIndex: view.currentIndex
        anchors.bottom: view.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        delegate: Rectangle {
            implicitWidth: 8
            implicitHeight: 8
            radius: width / 2
            color: "#32cd32"
            opacity: index === indicator.currentIndex ? 0.95 : pressed ? 0.7 : 0.4
            required property int index
            Behavior on opacity {
                OpacityAnimator {
                    duration: 100
                }
            }
        }
    }
    ListModel{
        id: testmodel
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }
        ListElement{
            Name: "Screenshot from 2024-09-08 17-59-53.png"
            Filesize: "2.3 MB"
            ID: "1"
        }

    }
}
