import Quickshell
import QtQuick
import QtQuick.Layouts

Text {
    text: Qt.formatDateTime(clock.date, "hh:mm")
    color: Colors.palette.primary90
    font {
        family: "3270 Nerd Font"
        pixelSize: 23
    }
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}

