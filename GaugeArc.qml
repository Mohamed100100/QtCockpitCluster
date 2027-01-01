import QtQuick
import QtQuick.Shapes

Item {
    id: root

    property real value: 0
    property real minimumValue: 0
    property real maximumValue: 100
    property string unit: ""
    property string caption: ""
    property color accentColor: "#2f8df5"
    property color trackColor: "#d9e5f3"

    readonly property real ratio: Math.max(0, Math.min(1,
        (value - minimumValue) / Math.max(0.0001, maximumValue - minimumValue)))
    readonly property real startAngle: 140
    readonly property real sweepAngle: 260
    readonly property real activeSweep: sweepAngle * ratio
    readonly property real centerX: width / 2
    readonly property real centerY: height * 0.52
    readonly property real radius: Math.min(width * 0.37, height * 0.37)

    function polarX(angle, r) {
        return centerX + r * Math.cos(angle * Math.PI / 180)
    }
    function polarY(angle, r) {
        return centerY + r * Math.sin(angle * Math.PI / 180)
    }

    Shape {
        anchors.fill: parent
        antialiasing: true

        ShapePath {
            strokeColor: root.trackColor
            strokeWidth: 13
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            startX: root.polarX(root.startAngle, root.radius)
            startY: root.polarY(root.startAngle, root.radius)

            PathArc {
                x: root.polarX(root.startAngle + root.sweepAngle, root.radius)
                y: root.polarY(root.startAngle + root.sweepAngle, root.radius)
                radiusX: root.radius
                radiusY: root.radius
                useLargeArc: true
                direction: PathArc.Clockwise
            }
        }

        ShapePath {
            strokeColor: root.accentColor
            strokeWidth: 13
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            startX: root.polarX(root.startAngle, root.radius)
            startY: root.polarY(root.startAngle, root.radius)

            PathArc {
                x: root.polarX(root.startAngle + root.activeSweep, root.radius)
                y: root.polarY(root.startAngle + root.activeSweep, root.radius)
                radiusX: root.radius
                radiusY: root.radius
                useLargeArc: root.activeSweep > 180
                direction: PathArc.Clockwise
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: root.centerY - height / 2 - 12
        text: Math.round(root.value)
        color: "#173357"
        font.pixelSize: Math.min(root.width * 0.22, 64)
        font.weight: Font.Light
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: root.centerY + 38
        text: root.unit
        color: "#5e7898"
        font.pixelSize: 15
        font.letterSpacing: 1.2
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: root.height - 22
        text: root.caption.toUpperCase()
        color: "#7e97b8"
        font.pixelSize: 11
        font.weight: Font.DemiBold
        font.letterSpacing: 2.2
    }
}
