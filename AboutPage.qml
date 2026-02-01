import QtQuick
import QtQuick.Controls


Item {
    Rectangle{
        anchors.fill: parent
        color: "#242424"
    }
    TextArea{
        anchors.fill: parent
        color: "#32cd32"
        readOnly: true
        text: "test"
    }
}
