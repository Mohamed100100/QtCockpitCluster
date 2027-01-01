import QtQuick
import QtQuick.Shapes

Item {
    id: root
    anchors.fill: parent

    // Top status line.
    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 18
        spacing: 26

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: backend.timeText
            color: "#27435f"
            font.pixelSize: 19
            font.weight: Font.Medium
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: backend.driveMode
            color: "#1463cf"
            font.pixelSize: 14
            font.weight: Font.Bold
            font.letterSpacing: 1
        }

        Shape {
            width: 26
            height: 28
            anchors.verticalCenter: parent.verticalCenter
            antialiasing: true

            ShapePath {
                fillColor: "#2f8df5"
                strokeColor: "transparent"
                startX: 13
                startY: 1
                PathLine { x: 24; y: 24 }
                PathLine { x: 16; y: 21 }
                PathLine { x: 13; y: 27 }
                PathLine { x: 10; y: 21 }
                PathLine { x: 2; y: 24 }
                PathLine { x: 13; y: 1 }
            }
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: backend.energyMode
            color: "#3c6188"
            font.pixelSize: 14
            font.weight: Font.Medium
            font.letterSpacing: 1
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: backend.ambientTempC + "°C"
            color: "#3c6188"
            font.pixelSize: 14
            font.weight: Font.Medium
        }
    }

    // Left speed gauge panel.
    Rectangle {
        x: 104
        y: 126
        width: 312
        height: 344
        radius: 38
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#B8FFFFFF" }
            GradientStop { position: 1.0; color: "#6BE0EDFB" }
        }
        border.color: "#bfd9f4"
        border.width: 1.5
    }

    GaugeArc {
        x: 112
        y: 128
        width: 296
        height: 332
        value: backend.speedKmh
        minimumValue: 0
        maximumValue: 200
        unit: "km/h"
        caption: "Speed"
        accentColor: "#2f8df5"
    }

    // Center navigation / ADAS cluster.
    Shape {
        x: 570
        y: 104
        width: 60
        height: 72
        antialiasing: true

        ShapePath {
            fillColor: "#1b70e5"
            strokeColor: "#8CFFFFFF"
            strokeWidth: 1.2
            startX: 30
            startY: 0
            PathLine { x: 56; y: 46 }
            PathLine { x: 38; y: 46 }
            PathLine { x: 38; y: 70 }
            PathLine { x: 22; y: 70 }
            PathLine { x: 22; y: 46 }
            PathLine { x: 4; y: 46 }
            PathLine { x: 30; y: 0 }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 168
        text: backend.navigationDistanceM + " m"
        color: "#17365c"
        font.pixelSize: 39
        font.weight: Font.DemiBold
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 212
        text: backend.navigationRoad
        color: "#365a80"
        font.pixelSize: 15
        font.weight: Font.Medium
        font.letterSpacing: 0.5
    }

    RoadView {
        x: 398
        y: 240
        width: 404
        height: 360
    }

    // Right power gauge panel.
    Rectangle {
        x: 784
        y: 126
        width: 312
        height: 344
        radius: 38
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#B8FFFFFF" }
            GradientStop { position: 1.0; color: "#6BE0EDFB" }
        }
        border.color: "#bfd9f4"
        border.width: 1.5
    }

    GaugeArc {
        x: 792
        y: 128
        width: 296
        height: 332
        value: backend.powerKwh
        minimumValue: 0
        maximumValue: 40
        unit: "kWh"
        caption: "Power"
        accentColor: "#2f8df5"
    }

    // Small round quick-status icons.
    Rectangle {
        x: 78
        y: 532
        width: 42
        height: 42
        radius: 21
        color: "#94FFFFFF"
        border.color: "#acd0f5"
        border.width: 1.5

        Text {
            anchors.centerIn: parent
            text: "P"
            color: "#5f7c9e"
            font.pixelSize: 17
            font.weight: Font.DemiBold
        }
    }

    Rectangle {
        x: 1080
        y: 532
        width: 42
        height: 42
        radius: 21
        color: "#94FFFFFF"
        border.color: "#acd0f5"
        border.width: 1.5

        Text {
            anchors.centerIn: parent
            text: "EV"
            color: "#2f7fe6"
            font.pixelSize: 11
            font.weight: Font.Bold
        }
    }

    // Bottom trip / gear / odometer strip.
    Text {
        x: 138
        y: 592
        text: "TripA " + backend.tripKm.toFixed(0) + " km"
        color: "#2a4767"
        font.pixelSize: 16
        font.weight: Font.Medium
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 585
        spacing: 34

        Repeater {
            model: ["P", "R", "N", "D"]

            Item {
                width: 30
                height: 38

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 0
                    text: modelData
                    color: modelData === backend.gear ? "#1565d8" : "#516d8e"
                    font.pixelSize: modelData === backend.gear ? 22 : 18
                    font.weight: modelData === backend.gear ? Font.Bold : Font.Medium
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 32
                    width: 18
                    height: 3
                    radius: 1.5
                    color: "#2f8df5"
                    visible: modelData === backend.gear
                }
            }
        }
    }

    Text {
        x: 950
        y: 592
        text: "ODO " + backend.odometerKm + " km"
        color: "#2a4767"
        font.pixelSize: 16
        font.weight: Font.Medium
    }
}
