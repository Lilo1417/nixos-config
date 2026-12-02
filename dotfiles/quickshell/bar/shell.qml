import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Wayland

ShellRoot {
        PanelWindow {
            WlrLayershell.namespace: "quickshell.bar"
            screen: Quickshell.screens.find(s => s.name === LocalConfig.barScreen)
            anchors {
                top:true
                left:true
                right:true
            }
            margins {
                right:10
                left:10
                top:10
            }
            implicitHeight: 35
            color: "transparent"

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#50000000"

                // Left-Modules
                RowLayout {
                    id: leftGroup
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter 
                    spacing: 10
                    Workspaces {}
                    SystemButton {}
                }

                // Center-Modules
                RowLayout {
                    id: centerGroup
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 10
                    Clock {}
                }
                // Right-Modules
                RowLayout {
                    id: rightGroup
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.rightMargin: 10
                    spacing: 10

                    BatteryDial {}
                    VolumeDial {}
                    MicDial {}
                    Network {}
                }

            }
        }
    }
