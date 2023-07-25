import QtQuick
import QtQuick.Controls

Item {
    Rectangle{
        anchors.fill: parent
        color: "#242424"
        TextArea {
                id: consoleText
                anchors.fill: parent
                width: parent.width
                height: parent.height
                anchors.margins: 20
                color: "#32cd32"
                readOnly: true
                Rectangle{
                    anchors.fill: parent
                    color: "black"
                }
        }

        Connections{
            target: consoleHandler
            onMessageReceived: {
                consoleText.append(msg)
            }
        }
    }
}
