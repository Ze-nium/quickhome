pragma Singleton
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import QtQuick
import qs.Auxiliary

Singleton {
    id: root
    readonly property PwNode defaultSink: Pipewire.defaultAudioSink
    readonly property real vol: defaultSink.audio.volume
    readonly property bool muted: defaultSink.audio.muted
    PwObjectTracker {
        objects: [ root.defaultSink ]
    }

    onVolChanged: () => {
        // console.log("[i] We detected a change in volume!");
        States.vol = vol
        sinkUpdated("VOL_CHANGED")
    }

    onMutedChanged: () => {
        States.isMuted = muted
        sinkUpdated("MUTED_CHANGED")
    }

    signal sinkUpdated(reason: string)
}
