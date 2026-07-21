import qs
import qs.components
import QtQuick

BarText {
    id: root
    text: Qt.formatDateTime(new Date(), "ddd, MMM dd - HH:mm")
    color: Theme.fg

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.text = Qt.formatDateTime(new Date(), "ddd, MMM dd - HH:mm")
    }
}
