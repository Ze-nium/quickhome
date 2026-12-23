import Quickshell
import Quickshell.Widgets
import Quickshell.Wayland
import QtQuick
import qs.Auxiliary
import qs.Widgets

PanelWindow {
    id: root
    implicitHeight: 200
    implicitWidth: 70

    color: "#00000000"
    anchors {
        right: true
    }

    exclusionMode: ExclusionMode.Ignore
    // BackgroundEffect.blurRegion: Region {
    //     id: blurRegion
    //     x: 0
    //     width: volumeContainer.width
    //     height: volumeContainer.height
    //     radius: volumeContainer.radius
    // }
    // Drop the blurRegion completely once slid off-screen so Hyprland doesn't flash full-window blur
    BackgroundEffect.blurRegion: visibleBlurWidth > 0 ? blurMask : null

    readonly property real visibleBlurWidth: Math.max(
        0,
        Math.min(volumeContainer.x + volumeContainer.width, root.width) - Math.max(0, volumeContainer.x)
    )

    Region {
        id: blurMask
        x: Math.max(0, volumeContainer.x)
        y: Math.max(0, volumeContainer.y)
        width: root.visibleBlurWidth
        height: volumeContainer.height
        radius: volumeContainer.radius
    }

    Connections {
        target: VolumeWatcher
        function onSinkUpdated(reason: string) {
            console.log("Signal received:", reason)
            volumeContainer.state = "VISIBLE"
            if (reason == "MUTED_CHANGED") {
                sliderRect.color = VolumeWatcher.muted ? "#444444" : "#EDEDE9"
            }
        }
    }

    Timer {
        id: delayTimer
        running: false
        interval: 2000
        repeat: false
        onTriggered: {
            if (volumeContainer.state == "VISIBLE") {
                volumeContainer.state = "HIDDEN"
            }
        }
    }

        ClippingRectangle {
            id: volumeContainer
            implicitWidth: 40
            implicitHeight: 200
            // color: "#FF4F7942"
            color: "black"
            opacity: 0.5
            radius: 15
            state: "HIDDEN"

            // State Transitions
            states: [
                State {
                    name: "VISIBLE"
                    PropertyChanges {
                        volumeContainer.x: 0
                    }
                },
                State {
                    name: "HIDDEN"
                    PropertyChanges {
                        volumeContainer.x: 100
                    }
                }
            ]

            transitions: [
                Transition {
                    to: "*"
                    ParallelAnimation {
                        NumberAnimation {
                            target: volumeContainer
                            property: "x"
                            duration: 200
                            easing: Easing.OutCubic
                        }
                        ScriptAction {
                            script: {
                                if (delayTimer.running) {
                                    delayTimer.restart()
                                } else {
                                    delayTimer.running = true
                                }
                            }
                        }
                    }
                }
            ]

            // The slider volume
            Rectangle {
                id: sliderRect
                anchors {
                    bottom: parent.bottom
                }
                color: "#EDEDE9"
                opacity: 1
                implicitHeight: VolumeWatcher.vol * 200
                implicitWidth: parent.width

                Behavior on implicitHeight {
                    NumberAnimation {
                        easing.type: Easing.OutCubic
                        duration: 200
                    }
                }

                Behavior on color {
                    ColorAnimation {
                        easing.type: Easing.OutCubic
                        duration: 300
                    }
                }

            }

//             WrapperItem {
//                 anchors.bottom: parent.bottom
//                 leftMargin: 5
//                 bottomMargin: 1
//                 IconImage {
//                     source: VolumeWatcher.muted ? "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxZW0iIGhlaWdodD0iMWVtIiB2aWV3Qm94PSIwIDAgMTYgMTYiPgoJPHBhdGggZD0iTTAgMGgxNnYxNkgweiIgZmlsbD0ibm9uZSIgLz4KCTxwYXRoIGZpbGw9IiMwMDAiIGQ9Ik05LjI5MyAxYy4zOSAwIC43MDcuMzE3LjcwNy43MDd2MTIuNTg2YS43MDcuNzA3IDAgMCAxLTEuMjA3LjVMNSAxMVY1bDMuNzkzLTMuNzkzYS43LjcgMCAwIDEgLjUtLjIwN000IDExSDNhMiAyIDAgMCAxLTItMlY3YTIgMiAwIDAgMSAyLTJoMXptMTAuMjkzLTVhLjcwNy43MDcgMCAwIDEgLjUgMS4yMDdMMTQgOGwuNzkzLjc5M2EuNzA4LjcwOCAwIDAgMS0xIDFMMTMgOWwtLjc5My43OTNhLjcwNy43MDcgMCAwIDEtMS0xTDEyIDhsLS43OTMtLjc5M2EuNzA4LjcwOCAwIDAgMSAxLTFMMTMgN2wuNzkzLS43OTNhLjcuNyAwIDAgMSAuNS0uMjA3IiAvPgo8L3N2Zz4K" : "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxZW0iIGhlaWdodD0iMWVtIiB2aWV3Qm94PSIwIDAgMTYgMTYiPgoJPHBhdGggZD0iTTAgMGgxNnYxNkgweiIgZmlsbD0ibm9uZSIgLz4KCTxnIGZpbGw9IiMwMDAiPgoJCTxwYXRoIGQ9Ik05LjI5MyAxYy4zOSAwIC43MDcuMzE3LjcwNy43MDd2MTIuNTg2YS43MDcuNzA3IDAgMCAxLTEuMjA3LjVMNSAxMVY1bDMuNzkzLTMuNzkzYS43LjcgMCAwIDEgLjUtLjIwN00xMiAyLjgwNGE2IDYgMCAwIDEgMCAxMC4zOTJsLS41LS44NjZhNSA1IDAgMCAwIDAtOC42NnoiIC8+CgkJPHBhdGggZD0iTTExIDQuNTM2YTQgNCAwIDAgMSAwIDYuOTI4bC0uNS0uODY2YTMgMyAwIDAgMCAwLTUuMTk2ek00IDExSDNhMiAyIDAgMCAxLTItMlY3YTIgMiAwIDAgMSAyLTJoMXoiIC8+Cgk8L2c+Cjwvc3ZnPgo="
//                     implicitSize: 30
//
//                 }
//             }
        }
}
