import Quickshell
import QtQuick
import qs.Auxiliary
import Quickshell.Widgets
import QtQuick.Controls
import Quickshell.Services.Notifications
import Quickshell.Widgets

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
    }
    implicitHeight: 100
    implicitWidth: 400
    Item {
        id: wrapperItem
        anchors {
            fill: parent
            centerIn: parent
        }
        opacity: 1
        Rectangle {
            id: bgRect
            color: "#1b1b1b"
            state: "IDLE"
            anchors {
                fill: parent
                centerIn: parent
            }
            topLeftRadius: 15
            bottomLeftRadius: 15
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
                                // console.log("[i] NotificationWindow.qml: State transition activated");
                                notificationWindow.visible = true;
                            }
                        }
                        ParallelAnimation {
                            // New sliding animation
                            XAnimator {
                                duration: 500
                                target: wrapperItem
                                easing {
                                    type: Easing.OutQuint
                                }
                                from: 400; to: 0;
                            }
                            OpacityAnimator {
                                target: wrapperItem
                                from: 0
                                to: 1
                                duration: 500
                            }
                        }
                    }
                },
                Transition {
                    from: "NOTIFICATION_RECEIVED"
                    to: "NOTIFICATION_DISMISSED"
                    SequentialAnimation {
                        // New sliding animation
                        ParallelAnimation {
                            XAnimator {
                                duration: 500
                                target: wrapperItem
                                easing {
                                    type: Easing.OutQuint
                                }
                                from: 0; to: 400;
                            }
                            OpacityAnimator {
                                target: wrapperItem
                                from: 1.0
                                to: 0.0
                                duration: 500
                            }
                        }
                        ScriptAction {
                            script: {
                                notificationWindow.visible = false;
                                bgRect.state = "IDLE";
                                // console.log("[i] NotificationWindow.qml: Going to IDLE state");
                            }
                        }
                    }
                }
            ]

            // Pulsing animation
            SequentialAnimation {
                id: pulseNotifWindow
                running: false
                ColorAnimation {
                    target: bgRect
                    property: "color"
                    to: "#FFFFFF"
                    duration: 0
                }
                ColorAnimation {
                    target: bgRect
                    property: "color"
                    to: "#1b1b1b"
                    easing.bezierCurve: [0, 0.98, 0.43, 1]
                    duration: 400
                }
            }
        }

        MouseArea {
            id: dismissButton
            anchors {
                centerIn: parent
                fill: parent
            }
            onClicked: {
                console.log("[i] NotificationWindow.qml: dismissButton pressed");
                bgRect.state = "NOTIFICATION_DISMISSED";
                // If notification doesnt exist, don't send the dismiss signal
                if (!States.currentNotif) {
                    States.currentNotif.dismiss();
                }
            }
        }

        // Timer for automatically dismissing notifications after a set time
        Timer {
            id: dismissTimer

            interval: 5000
            running: false
            repeat: false
            onTriggered: {
                // Don't expire the notification if it got dismissed already
                expireIndicator.width = 0
                if (!States.currentNotif) {
                    States.currentNotif.expire();
                }
                bgRect.state = "NOTIFICATION_DISMISSED"}
        }

        // Sliding timer that indicates when the notification will expire
        Rectangle {
            id: expireIndicator
            width: 0
            implicitHeight: 1
            anchors {
                bottom: parent.bottom
                right: parent.right
            }
            Behavior on width {
                NumberAnimation {
                    duration: States.notifExpiry * 1000
                }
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
                function onNotifReceived(title: string, body: string, object: Notification, summary: string): void {
                    // console.log("[i] NotificationWindow.qml: Pong!", arguments[2]);
                    bgRect.state = "NOTIFICATION_RECEIVED";
                    notifTitleText.text = `${summary} [${title}]`;
                    notifTextBody.text = body;
                    States.currentNotif = object;
                    dismissTimer.running = true;
                    // Trigger the expireIndicator
                    expireIndicator.width = 385

                    if (object.image) {
                        appImage.source = object.image;
                        appImage.visible = true
                    } else {
                        appIcon.source = Quickshell.iconPath(object.appName.trim().toLowerCase(), true);
                    }
                    console.log("[i] NotificationWindow.qml: Image at", object.image)
                    console.log("[i] NotificationWindow.qml: Icon at", Quickshell.iconPath(object.appName.toLowerCase(),true))

                    // Trigger Pulse animation if there is already an existing notification
                    if (bgRect.state == "NOTIFICATION_RECEIVED") {
                        // console.log("[i] NotificationWindow.qml: Condition hit! Pulsing notif...");
                        pulseNotifWindow.start();
                    }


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

                font.pointSize: 16
                font.family: "Open Sans"
                font.weight: Font.Light
            }

            // Notification Body
            Text {
                id: notifTextBody
                anchors {
                    left: parent.left
                    right: parent.right
                    top: notifTitleText.bottom
                    bottomMargin: 12
                }

                elide: Text.ElideRight
                wrapMode: Text.Wrap
                maximumLineCount: 3
                color: "white"
                opacity: 1
                text: "Empty"
                font.pointSize: 12
                font.family: "Open Sans"
                font.weight: Font.Light
            }
        }

        // App Icon
        Rectangle {
            id: appIconRect
            implicitHeight: 60
            implicitWidth: this.implicitHeight
            color: "#00000000"
            anchors {
                right: parent.right
                verticalCenter: parent.verticalCenter
                rightMargin: 20
            }
            radius: 100

            Image {
                id: appImage
                visible: true
                source: ""
                width: 50
                height: 50
                sourceSize.height: 50
                sourceSize.width: 50
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
                anchors {
                    fill: parent
                    centerIn: parent
                }
            }

            IconImage {
                id: appIcon
                implicitSize: 50
                anchors {
                    fill: parent
                    centerIn: parent
                }
                source: ""
            }
        }
    }
}
