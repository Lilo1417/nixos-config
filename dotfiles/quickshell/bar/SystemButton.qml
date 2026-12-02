import QtQuick
import qs.modules.services
import QtQuick.Layouts
RowLayout {
    id: system_row
    anchors.margins: 10

    CircularDial {
        id: cpu_dial
        
        value: SystemResources.cpuPercent/100
        interactive: true

        progressColor: Colors.md3.primary
        iconText: ""

        onActivated: {
            popup.panelOpen = !popup.panelOpen
        }
        onAdjusted: newValue => {

        }

    }
    CircularDial {
        id: mem_dial
        
        value: SystemResources.memPercent/100
        interactive: true

        progressColor: Colors.md3.tertiary
        iconText: ""

        onActivated: {
            popup.panelOpen = !popup.panelOpen
        }
        onAdjusted: newValue => {
        }

    }
    BarPopup {
        id: popup
        anchorItem: system_row
        content: SystemPanelContent {}
    }
}
