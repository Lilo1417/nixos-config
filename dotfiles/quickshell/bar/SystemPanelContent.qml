import QtQuick
import qs.modules.services

Rectangle {
    id: root

    implicitWidth: col.implicitWidth + padding * 2
    implicitHeight: col.implicitHeight+ padding * 2
    radius: 8
    color: "#242424"
    border.color: "#3a3a3a"

    readonly property int padding: 16

    Column {
        id: col
        width: implicitWidth
        anchors.centerIn: parent
        spacing: 4

        HoriDial {
            id: cpu_dial
            progressColor: Colors.md3.primary
            value: SystemResources.cpuPercent/100
        }
        StatRow { 
            label: SystemResources.cpuName
            value: SystemResources.cpuTemp.toFixed(1) + "°C"
            textColor: Colors.md3.primary
        }
        HoriDial {
            id: mem_dial
            progressColor: Colors.md3.tertiary
            value: SystemResources.memPercent/100
        }
        StatRow {
            label: "Memory"
            value: SystemResources.memPercent
            textColor: Colors.md3.tertiary
        }
        // Text {
        //     color: Colors.md3.tertiary
        //     text: "Memory: " + SystemResources.memPercent.toFixed(1) + "%" }
    }
}
