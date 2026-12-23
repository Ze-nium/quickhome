import Quickshell
import QtQuick
import qs.Auxiliary
import qs.Widgets

PanelWindow {
    id: root
    exclusionMode: ExclusionMode.Normal
    exclusiveZone: 40

    anchors {
        top: true
        // left: true
        // right: true
    }

    implicitHeight: 30 + clockWidget.anchors.topMargin * 2
    implicitWidth: clockWidget.contentWidth + 350

    // Panel itself should be invisible, the rectangle is drawn over
    color: "#00000000"

    Rectangle {
        id: mainRect
        anchors.centerIn: parent
        anchors.fill: parent

        bottomLeftRadius: 10
        bottomRightRadius: 10

        color: "#ff1B1B1B"

        ClockWidget {
            id: clockWidget
            anchors {
                centerIn: parent
                topMargin: 10
                bottomMargin: this.topMargin
            }
            fontSize: 28
        }

        MouseArea {
            anchors {
                fill: parent
            }
            onClicked: {
                if (States.shown == "hidden") {
                    console.log("Opening bar!");
                    States.shown = "visible";
                } else {
                    console.log("Closing bar!");
                    States.shown = "hidden";
                }
            }
        }
    }

    PopupWindow {
        id: mainWindow
        anchor.window: root
        implicitWidth: root.implicitWidth
        implicitHeight: root.implicitHeight
        anchor.rect.y: root.height + 10

        color: Qt.rgba(255, 255, 255, 0)

        Rectangle {
            id: rsWidgetRect
            state: States.shown

            states: [
                State {
                    name: "visible"
                },
                State {
                    name: "hidden"
                }
            ]

            transitions: [
                Transition {
                    from: "hidden"
                    to: "visible"
                    SequentialAnimation {
                        ScriptAction {
                            script: {
                                mainWindow.visible = true;
                            }
                        }
                        OpacityAnimator {
                            target: rsWidgetRect
                            from: 0
                            to: 1
                            duration: 500
                        }
                    }
                },
                Transition {
                    from: "visible"
                    to: "hidden"
                    SequentialAnimation {
                        NumberAnimation {
                            target: rsWidgetRect
                            property: "opacity"
                            from: 1
                            to: 0
                            duration: 500
                        }
                        ScriptAction {
                            script: {
                                mainWindow.visible = false;
                            }
                        }
                    }
                }
            ]
            color: "#ff1b1b1b"

            implicitWidth: rsWidget.implicitWidth + 10
            implicitHeight: rsWidget.implicitHeight + 10
            radius: 5
            anchors {
                centerIn: parent
            }

            RedshiftWidget {
                id: rsWidget
                implicitWidth: 30
                implicitHeight: 30

                anchors {
                    centerIn: parent
                }
            }
        }
    }
}
