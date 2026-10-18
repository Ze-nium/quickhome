import Quickshell
import QtQuick

PanelWindow {
    id: notificationWindow
    exclusionMode: ExclusionMode.Ignore
    color: Qt.rgba(1, 1, 1, 0)
    anchors {
        top: true
        right: true
    }
    margins {
        top: 20
        right: 20
    }
    implicitHeight: 70
    implicitWidth: 350
    // Background Rectangle
    Rectangle {
        color: "#1B1B1B"
        anchors {
            fill: parent
            centerIn: parent
        }
        radius: 15
    }

    // Bounding rectangle for the text
    Rectangle {
        color: Qt.rgba(1, 1, 1, 0)
        implicitWidth: parent.width - 100
        implicitHeight: parent.height
        anchors {
            left: parent.left
            verticalCenter: parent.verticalCenter
            leftMargin: 10
        }

        Text {
            anchors {
                left: parent.left
                top: parent.top
                topMargin: 6
            }

            color: "white"
            text: "Hello World!"
            font.pointSize: 18
            font.family: "Open Sans"
            font.weight: Font.Light
        }

        Text {
            anchors {
                left: parent.left
                bottom: parent.bottom
                bottomMargin: 12
            }

            color: "white"
            text: "Hello World!"
            font.pointSize: 12
            font.family: "Open Sans"
            font.weight: Font.Light
        }
    }
}
