import QtQuick
import Quickshell
import Quickshell.Wayland
import "./shim"

ShellRoot {
    id: shellRoot
    property string activeTheme: Quickshell.env("QS_THEME") || "lossons-theme"
    property string themePath: Quickshell.env("QS_THEME_PATH") || ("/usr/share/sddm/themes/" + activeTheme)
    property var colors: Colors

    readonly property bool isQuickshell: sddmShim.isQuickshell

    readonly property var sddm: sddmShim.sddm
    readonly property var config: sddmShim.config
    readonly property var userModel: sddmShim.userModel
    readonly property var sessionModel: sddmShim.sessionModel

    SddmShim {
        id: sddmShim
        themePath: shellRoot.themePath
    }

    Loader {
        id: waylandLoader
        active: Quickshell.env("XDG_SESSION_TYPE") === "wayland"
        sourceComponent: Component {
            WlSessionLock {
                locked: true
                surface: Component {
                    WlSessionLockSurface {
                        Loader {
                            anchors.fill: parent
                            source: "file://" + shellRoot.themePath + "/Main.qml"
                        }
                    }
                }
            }
        }
    }
    Connections {
        target: sddmShim.sddm
        function onLoginSucceeded() { 
            if (waylandLoader.item) {
                waylandLoader.item.locked = false
                waylandLoader.active = false
            }
            Qt.quit()
        } 
    }
}
