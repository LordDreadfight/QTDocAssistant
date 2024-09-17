import QtQuick
import QtQuick.Controls

Item {
    SwipeView {
        id: view
        currentIndex: 0
        anchors.fill: parent
        Rectangle {
            id: firstPage
            color: "#000"
            Text {
                text: qsTr("firstpage")
                anchors.centerIn: parent
                color: "green"
            }
        }
        Rectangle {
            id: secondPage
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
}
