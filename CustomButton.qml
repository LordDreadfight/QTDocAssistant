import QtQuick
import QtQuick.Controls

Button {
    id: button
    text: "Push it"
    Rectangle{
        anchors.fill: parent
        implicitWidth: 120
        implicitHeight: 40
        color: "#000"
        radius: 2
        border.color: control.down ? "#17a81a" : "#32cd32"
    }
}

