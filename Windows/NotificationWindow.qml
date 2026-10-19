import Quickshell
import QtQuick
import qs.Auxiliary
import Quickshell.Widgets
import QtQuick.Controls
import Quickshell.Services.Notifications

PanelWindow {
    // Background Rectangle
    id: notificationWindow
    visible: false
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
    Item {
        id: wrapperItem
        anchors {
            fill: parent
            centerIn: parent
        }
        opacity: 1
        Rectangle {
            id: bgRect
            color: "#1B1B1B"
            state: "IDLE"
            anchors {
                fill: parent
                centerIn: parent
            }
            radius: 15
            // State Machine to allow notifications to pop up and disappear upon dismissal
            states: [
                State {
                    name: "NOTIFICATION_RECEIVED"
                },
                State {
                    name: "NOTIFICATION_DISMISSED"
                },
                State {
                    name: "IDLE"
                }
            ]
            transitions: [
                Transition {
                    from: "IDLE"
                    to: "NOTIFICATION_RECEIVED"
                    SequentialAnimation {
                        ScriptAction {
                            script: {
                                console.log("State transition activated");
                                notificationWindow.visible = true;
                            }
                        }
                        OpacityAnimator {
                            target: wrapperItem
                            from: 0
                            to: 1
                            duration: 500
                        }
                    }
                },
                Transition {
                    from: "NOTIFICATION_RECEIVED"
                    to: "NOTIFICATION_DISMISSED"
                    SequentialAnimation {
                        OpacityAnimator {
                            target: wrapperItem
                            from: 1.0
                            to: 0.0
                            duration: 500
                        }
                        ScriptAction {
                            script: {
                                notificationWindow.visible = false;
                                bgRect.state = "IDLE";
                                console.log("Going to IDLE state");
                            }
                        }
                    }
                }
            ]
        }

        MouseArea {
            id: dismissButton
            property Notification currentNotif
            anchors {
                centerIn: parent
                fill: parent
            }
            onClicked: {
                console.log("dismissButton pressed");
                bgRect.state = "NOTIFICATION_DISMISSED";
                currentNotif.dismiss();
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

            Connections {
                target: NotificationCenter
                function onNotifReceived() {
                    // console.log("Pong!", arguments[2]);
                    bgRect.state = "NOTIFICATION_RECEIVED";
                    notifTitleText.text = arguments[0];
                    notifTextBody.text = arguments[1];
                    dismissButton.currentNotif = arguments[2];
                }
            }
            // Notification Title
            Text {
                id: notifTitleText
                anchors {
                    left: parent.left
                    top: parent.top
                    topMargin: 6
                }

                color: "white"
                opacity: 1
                text: "Empty"

                font.pointSize: 18
                font.family: "Open Sans"
                font.weight: Font.Light
            }

            // Notification Body
            Text {
                id: notifTextBody
                width: parent.width
                anchors {
                    left: parent.left
                    bottom: parent.bottom
                    bottomMargin: 12
                }

                elide: Text.ElideRight
                color: "white"
                opacity: 1
                text: "Empty"
                font.pointSize: 12
                font.family: "Open Sans"
                font.weight: Font.Light
            }
        }
    }
}
