import QtQuick
import QtQuick.Controls

Item {
    SwipeView {
        id: view
        currentIndex: 2
        anchors.fill: parent
        Rectangle {
            color: "#242424"
            Text {
                id: title1
                text: qsTr("General")
                font.underline: true
                font.pointSize: 24
                x: 20
                y: 20
                color: "#32cd32"
                anchors.bottomMargin: 100
            }
            ScrollView{
                anchors.top: title1.bottom
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: 20
                MouseArea{
                    anchors.fill: parent
                    onPressed: {
                        focus = true
                    }
                }
                Column{
                    spacing: 5
                    CustomComboBox{
                        width: 200
                        model:
                            [
                            "English",
                            "Deutsch",
                            "Русский"
                        ]
                    }
                    CustomComboBox{
                        width: 200
                        model:
                            [
                            "Dark Theme",
                            "Light Theme",
                        ]
                    }
                    CustomTextField{
                        id: animTimeInput
                        placeholderText: "Anim-time(ms)"
                    }
                    CustomCheckBox{
                        text: "OCR"
                    }
                    CustomCheckBox{
                        text: "Debug enabled"
                    }
                    CustomCheckBox{
                        text: "Save original Photo"
                    }

                }
            }
        }
        Rectangle {
            color: "#242424"
            Text {
                id: title2
                text: qsTr("Camera")
                font.underline: true
                font.pointSize: 24
                x: 20
                y: 20
                color: "#32cd32"
            }
            ScrollView{
                anchors.top: title2.bottom
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: 20
                MouseArea{
                    anchors.fill: parent
                    onPressed: {
                        focus = true
                    }
                }
                Column{
                    spacing: 5
                    Label{
                        text: "Image Type:"
                        font.pointSize: 16
                        color: "#32cd32"
                        x: 5
                        y: 5
                    }
                    CustomComboBox{
                        model: [".png", ".pdf", ".jpg", ".jpeg"]
                    }
                    Label{
                        text: "Camera:"
                        font.pointSize: 16
                        color: "#32cd32"
                        x: 5
                        y: 5
                    }
                    CustomComboBox{
                        model: ["Camerafront", "Cameraback"]
                    }
                }
            }

        }
        Rectangle {
            color: "#242424"
            Text {
                id: title3
                text: qsTr("Categories")
                font.underline: true
                font.pointSize: 24
                x: 20
                y: 20
                color: "#32cd32"
            }
            ScrollView{
                anchors.top: title3.bottom
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: 20
                Column{
                    spacing: 5
                    Row{
                        id:itemInput
                        spacing: 5
                        width: parent.width
                        CustomTextField{
                            id: nameInput
                            placeholderText: "Input new item..."
                        }
                        Rectangle{
                            color: "#323232"
                            radius: 5
                            width: 100
                            height: parent.height
                            Text {
                                anchors.centerIn: parent
                                text: qsTr("ADD")
                                color: "#32cd32"
                            }
                            MouseArea{
                                anchors.fill: parent
                                onEntered: parent.color="#464646"
                                onExited: parent.color="#323232"
                                onClicked: {
                                    var newItem = {
                                        name: nameInput.text,
                                        createdAt: new Date()
                                    }
                                    myModel.append(newItem)
                                }
                            }
                        }
                    }
                    Row{
                        id: itemEdit
                        width: parent.width
                        spacing: 5
                        anchors.top: itemInput.bottom
                        Button {
//                            color: "#323232"
//                            radius: 5
//                            width: 100
//                            height: itemEdit.height
                            text: "Edit Item"
                            onClicked: {
                                var currentItem = myModel.get(currentIndex)
                                // Handle item edit
                            }
                        }
                        Button {
//                            color: "#323232"
//                            radius: 5
//                            width: 100
//                            height: itemEdit.height
                            text: "Delete Item"
                            onClicked: {
                                myModel.remove(currentIndex)
                            }
                        }
                    }
//                    ListModel {
//                        id: myModel
//                        ListElement { name: "Item 1"; createdAt: new Date(); }
//                        ListElement { name: "Item 2"; createdAt: new Date(); }
//                        ListElement { name: "Item 3"; createdAt: new Date(); }
//                    }
//                    ListView{
//                        id: listView
//                        anchors.top: itemEdit.bottom
//                        width: parent.width
//                        height: parent.height
//                        model: myModel
//                        delegate: Item {
//                            width: parent.width
//                            height: 40
//                            Text {
//                                text: name
//                                anchors.verticalCenter: parent.verticalCenter
//                                anchors.left: parent.left
//                                leftPadding: 10
//                            }
//                            Text {
//                                text: "Created at: " + createdAt.toString()
//                                anchors.verticalCenter: parent.verticalCenter
//                                anchors.right: parent.right
//                                rightPadding: 10
//                            }
//                        }
//                    }
                }
            }
        }
    }
    PageIndicator {
        id: indicator
        count: view.count
        currentIndex: view.currentIndex
        anchors.bottom: view.bottom
        anchors.horizontalCenter: parent.horizontalCenter
    }
}
