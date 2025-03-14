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
                    width: parent.width ;height: 52

                    Rectangle{
                        id: background
                        color: testlistviewname.currentIndex == index ? "#666" : (index % 2 == 0 ? "#363636" : "#424242")
                        anchors.fill: parent
                    }
                    Column{
                        padding: 8
                        anchors.left: parent.left
                        anchors.right: detailsButton.left
                        anchors.rightMargin: 6
                        Text{text: "Filename: " + Name; color: "#32cd32"; elide: Text.ElideMiddle; width: parent.width}
                        Text{text: "Filesize: " + Filesize; color: "#32cd32"; elide: Text.ElideMiddle; width: parent.width}
                    }
                    Rectangle{
                        id: detailsButton
                        height: 36
                        width: height
                        radius: height
                        color: "#242424"
                        anchors.verticalCenter: parent.verticalCenter
                        border.width: 2
                        border.color: "#565656"
                        z: 1
                        anchors.right: parent.right
                        anchors.rightMargin: 8
                        Rectangle{
                            width: 12
                            height: 2
                            rotation: 45
                            anchors.horizontalCenter: parent.horizontalCenter
                            anchors.topMargin: 13
                            anchors.top: parent.top
                            color: "#565656"
                        }
                        Rectangle{
                            width: 12
                            height: 2
                            rotation: -45
                            anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottomMargin: 13
                            anchors.bottom: parent.bottom
                            color: "#565656"
                        }
                        MouseArea{
                            anchors.fill: parent
                            onClicked: {
                                testlistviewname.currentIndex = index
                                view.setCurrentIndex(1) //  switch to detailed view
                            }
                        }
                    }
                    MouseArea{
                        anchors.fill: parent
                        onClicked: testlistviewname.currentIndex = index
                    }
                }
            }
            ListView{
                id: testlistviewname
                width: parent.width
                height: parent.height
                orientation: ListView.Vertical
                model: testmodel
                delegate: listViewModel

            }
        }
        Rectangle {
            id: detailedPage
            color: "#242424"
            Column{
                spacing: 5
                padding: 8
                Text{
                    text: "Filename"
                    color: "#32cd32"
                }

                CustomTextField{
                    id: filename
                    placeholderText: "write Filename here..."
                }

                Row{
                    spacing: 5
                    Column{
                        spacing: 5
                        Text {
                            text: "Filetype"
                            color: "#32cd32"
                        }
                        CustomComboBox{
                            model: [".png", ".gif", ".jpg", ".jpeg", ".pdf"]
                        }
                    }
                    Column{
                        spacing: 5
                        Text {
                            text: "Category"
                            color: "#32cd32"
                        }
                        CustomComboBox{
                            model: ["Important", "Receipt", "Gov", "Tutorial", "Other"]
                        }
                    }
                }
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
            Name: "Screenshot from this is a longer text to test if elide works 2024-09-08 17-59-53.png"
            Filesize: "2.8 MB"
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
