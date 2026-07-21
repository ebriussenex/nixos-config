import QtQuick
import qs

Item {
    id: root
    property string label
    property string value
    signal clicked

    implicitWidth: text.implicitWidth
    implicitHeight: text.implicitHeight

    BarText {
        id: text
        anchors.fill: parent
        text: root.label + ": " + root.value + "%"
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
