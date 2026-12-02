import QtQuick
import QtQuick.Controls
import Quickshell.Services.Pipewire

CircularDial {
    id: root

    readonly property PwNode source: Pipewire.defaultAudioSource
    PwObjectTracker {
        objects: [root.source]
    }



    readonly property bool muted: source?.audio?.muted ?? false

    value: source?.audio?.volume ?? 0

    progressColor: muted ? "#888888" : Colors.md3.primary
    iconColor: muted ? "#888888" : "#ffffff"
    // tooltipText: muted ? "Muted" : "Volume: " + Math.round(value*100) + "%"
    iconText: muted ? "󰍭" : ""



    onAdjusted: newValue => {
        if (source?.audio) source.audio.volume=newValue
    }
    onActivated: {
        if (source?.audio) source.audio.muted = !source.audio.muted
    }


}
