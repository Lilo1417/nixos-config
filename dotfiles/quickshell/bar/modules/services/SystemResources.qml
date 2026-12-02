pragma Singleton
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property real cpuPercent: 0.0
    property real memPercent: 0.0
    property real cpuTemp: 0.0
    property string cpuName: ""
    // property bool active: false
    property bool active: true

    Process {
        id: statsProc
        command: ["python3", "/home/lilo/.config/quickshell/bar/scripts/system_stats.py"]
        running: root.active
        stdout: SplitParser {
            onRead: data => {
                const stats = JSON.parse(data)
                root.cpuPercent = stats.cpu_percent
                root.memPercent = stats.mem_percent
                root.cpuTemp = stats.cpu_temp
                root.cpuName = stats.cpu_name
            }
        }
    }
}
