import QtQuick
import QtQuick.Controls

Item {
    SwipeView {
        id: view
        currentIndex: 0
        anchors.fill: parent
        Rectangle {
            id: firstPage
            color: "#242424"
            Text {
                text: qsTr("firstpage")
                anchors.centerIn: parent
                color: "green"
            }
            }
        Rectangle {
            id: secondPage
            color: "#242424"
            Text {
                text: qsTr("secondpage")
                anchors.centerIn: parent
                color: "green"
            }
        }
        Rectangle {
            id: thirdPage
            color: "#242424"
            Text {
                text: qsTr("thirdpage")
                anchors.centerIn: parent
                color: "green"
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
