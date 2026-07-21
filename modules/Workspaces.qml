import QtQuick
import Quickshell.Hyprland
import qs

Row {
    spacing: 8

    Repeater {
        model: 9

        Text {
            id: wsroot
            required property int index

            property var ws: Hyprland.workspaces.values.find(w => w.id === wsroot.index + 1)
            property bool isActive: Hyprland.focusedWorkspace?.id === (wsroot.index + 1)

            text: wsroot.index + 1
            color: isActive ? Theme.green : (ws ? Theme.fg : Theme.grey)
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
            font.bold: true

            MouseArea {
                anchors.fill: parent
                onClicked: Hyprland.dispatch('hl.dsp.focus({ workspace = ' + (wsroot.index + 1) + ' })')
            }
        }
    }
}
