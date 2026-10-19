import Quickshell
import QtQuick
import qs.Auxiliary
import Quickshell.Widgets
import QtQuick.Controls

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
        id: bgRect
        color: "#1B1B1B"
        anchors {
            fill: parent
            centerIn: parent
        }
        radius: 15
    }

    MouseArea {
        anchors {
            centerIn: parent
            fill: parent
        }
        onClicked: {
            NotificationCenter.notifObject.dismiss();
        }
    }

    // Bounding rectangle for the text
    Rectangle {
        id: boundingRect
        color: Qt.rgba(1, 1, 1, 0)
        implicitWidth: parent.width - 100
        implicitHeight: parent.height
        anchors {
            left: parent.left
            verticalCenter: parent.verticalCenter
            leftMargin: 10
        }

        // Notification Title
        Text {
            anchors {
                left: parent.left
                top: parent.top
                topMargin: 6
            }

            color: "white"
            text: NotificationCenter.notifTitle
            font.pointSize: 18
            font.family: "Open Sans"
            font.weight: Font.Light
        }

        // Notification Body
        Text {
            width: parent.width
            anchors {
                left: parent.left
                bottom: parent.bottom
                bottomMargin: 12
            }

            elide: Text.ElideRight
            color: "white"
            text: NotificationCenter.notifTxtBody
            font.pointSize: 12
            font.family: "Open Sans"
            font.weight: Font.Light
        }
    }
}
