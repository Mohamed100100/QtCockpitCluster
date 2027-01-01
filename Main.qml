import QtQuick
import QtQuick.Controls

Window {
    id: root

    width: 1200
    height: 675
    minimumWidth: 960
    minimumHeight: 540
    visible: true
    title: "Qt Cockpit Cluster"
    color: "#cbd8e9"

    Item {
        id: stage
        width: 1200
        height: 675
        anchors.centerIn: parent
        scale: Math.min(root.width / 1200, root.height / 675)
        transformOrigin: Item.Center

        // Soft automotive-style background.
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#f7f9fd" }
                GradientStop { position: 0.38; color: "#dfe9f5" }
                GradientStop { position: 0.72; color: "#c9d9ec" }
                GradientStop { position: 1.0; color: "#b3c6df" }
            }
        }

        Rectangle {
            x: -230
            y: -330
            width: 760
            height: 760
            radius: 380
            color: "#ffffff"
            opacity: 0.42
        }

        Rectangle {
            x: 790
            y: 240
            width: 720
            height: 720
            radius: 360
            color: "#6ea8ff"
            opacity: 0.06
        }

        // Subtle horizontal light sweep.
        Rectangle {
            x: 0
            y: 312
            width: 1200
            height: 160
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#00FFFFFF" }
                GradientStop { position: 0.50; color: "#3DFFFFFF" }
                GradientStop { position: 1.0; color: "#00FFFFFF" }
            }
        }

        SystemCheckScreen {
            anchors.fill: parent
            opacity: backend.screen === "check" ? 1 : 0
            visible: opacity > 0.001
            Behavior on opacity {
                NumberAnimation { duration: 350; easing.type: Easing.InOutQuad }
            }
        }

        DriveScreen {
            anchors.fill: parent
            opacity: backend.screen === "drive" ? 1 : 0
            visible: opacity > 0.001
            Behavior on opacity {
                NumberAnimation { duration: 350; easing.type: Easing.InOutQuad }
            }
        }
    }

    Shortcut {
        sequence: "Space"
        onActivated: {
            if (backend.screen === "check")
                backend.skipSystemCheck()
            else
                backend.restartSystemCheck()
        }
    }
}
