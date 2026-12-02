import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

RowLayout {
    spacing: 0
    Repeater {
        model: 10

        ColumnLayout {
            id: wsButton
            spacing: 0
            required property int index

            property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
            property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)

            visible: !!ws

            implicitWidth: 20
            implicitHeight: 25

            Rectangle {
                color: "transparent"
                border.width: 1
                radius: 13
                border.color: wsButton.isActive ? Colors.md3.primary : "transparent"

                implicitWidth: 25

                implicitHeight: 25
                Text {
                    text: wsButton.index + 1
                    anchors.centerIn: parent
                    color: Colors.md3.on_surface
                    font {
                        family: "3270 Nerd Font"
                        pixelSize: 17
                    }
                }
            }
        }
    }
}
