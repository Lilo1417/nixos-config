import Quickshell
import Quickshell.Networking
import QtQuick
import QtQuick.Layouts

RowLayout {
    id: root
    spacing: 6

    property var wifiDevice: Networking.devices.values.find(d => d.type === DeviceType.Wifi)

    property var active: wifiDevice ? wifiDevice.networks.values.find(n => n.connected) : null

    readonly property real signal: active ? active.signaleStrength : 0

    readonly property string icon: {
        if (!Networking.wifiEnabled) return "󰤭"
        if (!active) return "󰤫"

        console.log(signal + " " + active.signal)
        return signal >= 1 ? "󰤨" 
        : signal >= 0.75 ? "󰤥"
        : signal >= 0.5 ? "󰤟"
        : signal >= 0.25 ? "󰤟"
        : "󰤯"
    }
    Text {
        text: root.icon
        color: Networking.wifiEnabled ? "#E89AA8" : "#5A4D3E"

        font {
            family: "3270 Nerd Font"
            pixelSize: 17
        }
    }

    Text {
        text: {
            if (!Networking.wifiEnabled) return "Off"
            if (!root.active) return "Disconnected"
            return root.active.name
        }

        color: "#f5e2c5"
        font {
            family: "3270 Nerd Font"
            pixelSize: 17
        }
    }
}
