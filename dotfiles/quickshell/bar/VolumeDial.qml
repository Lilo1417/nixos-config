import QtQuick
import Quickshell.Services.Pipewire

CircularDial {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    PwObjectTracker {
        objects: [root.sink]
    }



    readonly property bool muted: sink?.audio?.muted ?? false

    value: sink?.audio?.volume ?? 0

    progressColor: muted ? "#888888" : Colors.md3.primary
    iconColor: muted ? "#888888" : "#ffffff"
    // tooltipText: muted ? "Muted" : "Volume: " + Math.round(value*100) + "%"
    iconText: currentIcon()


    function currentIcon() {
        if (root.muted) return "";
        if (root.value<0.01) return "󰕿";
        if (root.value<0.5) return "󰖀";
        return "󰕾";
    }

    onAdjusted: newValue => {
        if (sink?.audio) sink.audio.volume=newValue
    }
    onActivated: {
        if (sink?.audio) sink.audio.muted = !sink.audio.muted
    }
}
