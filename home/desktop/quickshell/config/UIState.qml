pragma Singleton
import QtQuick

QtObject {
    property bool detailsOpen: false
    function toggle() {
        detailsOpen = !detailsOpen;
    }
}
