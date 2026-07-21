import qs
import qs.components
import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

// https://github.com/quickshell-mirror/quickshell/issues/78
// qmllint disable uncreatable-type
PanelWindow {
    // qmllint disable uncreatable-type
    id: root
    required property var modelData
    screen: modelData

    anchors.top: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 30
    color: "#151515"

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8

        Workspaces {}

        Item {
            Layout.fillWidth: true
        }

        StatItem {
            label: "CPU"
            value: SystemMonitor.cpuUsage
            onClicked: UIState.toggle()
        }
        Separator {}
        StatItem {
            label: "MEM"
            value: SystemMonitor.memUsage
            onClicked: UIState.toggle()
        }
        Separator {}
        ClockWidget {}
    }
}
