import Quickshell.Services.UPower

CircularDial {
    id: root

    property var battery: UPower.displayDevice

    visible: UPower.displayDevice.ready && UPower.displayDevice.isLaptopBattery

    readonly property bool charging: battery.state === UPowerDeviceState.Charging

    value: battery.percentage

    interactive: false

    progressColor: value > 0.2 ? Colors.md3.primary : Colors.md3.error_container
    iconColor: "#ffffff"
    iconText: charging ? "" : "󱐋"
}
