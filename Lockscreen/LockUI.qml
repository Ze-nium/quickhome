pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Effects
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Widgets
import qs.Auxiliary

Rectangle {
    anchors {
        centerIn: parent
        fill: parent
    }

    Image {
        source: "/home/kian/quickshell/Lockscreen/Extras/bg.jpg"
        anchors {
            centerIn: parent
            fill: parent
        }
    }

    Button {
        MultiEffect {
            blurEnabled: true
            blur: 1.0
        }
        background: Rectangle {
            color: Qt.rgba(1, 1, 1, 0.1)
        }
        anchors.centerIn: parent
        implicitWidth: 500
        implicitHeight: 200
        text: "Unlock me rn"
        onClicked: lock.locked = false
    }
}
