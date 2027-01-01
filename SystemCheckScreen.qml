import QtQuick
import QtQuick.Shapes

Item {
    id: root
    anchors.fill: parent

    // Decorative metallic blue wing accents around the main panel.
    Shape {
        x: 18
        y: 132
        width: 150
        height: 360
        antialiasing: true

        ShapePath {
            fillColor: "transparent"
            strokeColor: "#2d84e8"
            strokeWidth: 8
            capStyle: ShapePath.RoundCap
            startX: 112
            startY: 20
            PathCubic {
                control1X: 62
                control1Y: 58
                control2X: 38
                control2Y: 118
                x: 22
                y: 174
            }
            PathCubic {
                control1X: 12
                control1Y: 216
                control2X: 26
                control2Y: 272
                x: 74
                y: 334
            }
        }

        ShapePath {
            fillColor: "transparent"
            strokeColor: "#7cc0ff"
            strokeWidth: 2.5
            capStyle: ShapePath.RoundCap
            startX: 82
            startY: 52
            PathCubic {
                control1X: 48
                control1Y: 92
                control2X: 34
                control2Y: 140
                x: 24
                y: 180
            }
        }
    }

    Shape {
        x: 1032
        y: 132
        width: 150
        height: 360
        antialiasing: true

        ShapePath {
            fillColor: "transparent"
            strokeColor: "#2d84e8"
            strokeWidth: 8
            capStyle: ShapePath.RoundCap
            startX: 38
            startY: 20
            PathCubic {
                control1X: 88
                control1Y: 58
                control2X: 112
                control2Y: 118
                x: 128
                y: 174
            }
            PathCubic {
                control1X: 138
                control1Y: 216
                control2X: 124
                control2Y: 272
                x: 76
                y: 334
            }
        }

        ShapePath {
            fillColor: "transparent"
            strokeColor: "#7cc0ff"
            strokeWidth: 2.5
            capStyle: ShapePath.RoundCap
            startX: 68
            startY: 52
            PathCubic {
                control1X: 102
                control1Y: 92
                control2X: 116
                control2Y: 140
                x: 126
                y: 180
            }
        }
    }

    // Outer blue bezel.
    Rectangle {
        id: bezel
        x: 88
        y: 118
        width: 1024
        height: 402
        radius: 98
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#1f6dd1" }
            GradientStop { position: 0.26; color: "#4b9bf2" }
            GradientStop { position: 0.72; color: "#2f80df" }
            GradientStop { position: 1.0; color: "#1557b4" }
        }
        border.color: "#8ccfff"
        border.width: 2
        opacity: 0.96
    }

    // Soft drop shadow behind the inner screen panel.
    Rectangle {
        x: 118
        y: 144
        width: 964
        height: 372
        radius: 84
        color: "#264f74a3"
    }

    // Inner silver screen panel.
    Rectangle {
        id: panel
        x: 105
        y: 133
        width: 990
        height: 372
        radius: 84
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#ffffff" }
            GradientStop { position: 0.45; color: "#f1f6fc" }
            GradientStop { position: 1.0; color: "#d6e3f2" }
        }
        border.color: "#ffffff"
        border.width: 2.5
    }

    // Top system-check heading.
    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 154
        spacing: 36

        Text {
            text: "‹"
            color: "#a7bfdc"
            font.pixelSize: 30
            font.weight: Font.DemiBold
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: backend.systemReady ? "SYSTEM READY" : "CHECKING FOR SYSTEM"
            color: "#1c3557"
            font.pixelSize: 17
            font.weight: Font.DemiBold
            font.letterSpacing: 1.6
        }

        Text {
            text: "›"
            color: "#2f8df5"
            font.pixelSize: 30
            font.weight: Font.DemiBold
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 190
        text: "Completed... " + backend.systemCheckProgress + " %"
        color: "#1463cf"
        font.pixelSize: 27
        font.weight: Font.DemiBold
    }

    // Left check list.
    Column {
        x: 142
        y: 188
        spacing: 7

        Text {
            text: "Lamp"
            color: "#1d3557"
            font.pixelSize: 16
            font.weight: Font.DemiBold
            bottomPadding: 2
        }

        Repeater {
            model: ["Lens Light", "Fuse Connection", "Reflection"]

            Row {
                spacing: 10

                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: 6
                    height: 6
                    radius: 3
                    color: "#8ea5c0"
                }

                Text {
                    text: modelData
                    color: "#2a405f"
                    font.pixelSize: 13
                }
            }
        }

        Item { width: 1; height: 8 }

        Text {
            text: "Wheel"
            color: "#1d3557"
            font.pixelSize: 16
            font.weight: Font.DemiBold
            bottomPadding: 2
        }

        Repeater {
            model: ["Front Wheel Drive", "Hub", "Disk", "Tire Air Pressure"]

            Row {
                spacing: 10

                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: index === 3 ? 9 : 6
                    height: index === 3 ? 9 : 6
                    radius: width / 2
                    color: index === 3 ? "#2f8df5" : "#8ea5c0"
                }

                Text {
                    text: modelData
                    color: index === 3 ? "#1463cf" : "#2a405f"
                    font.pixelSize: 13
                    font.weight: index === 3 ? Font.DemiBold : Font.Normal
                }
            }
        }
    }

    // Side-profile car scan visualization.
    CarVisual {
        x: 350
        y: 242
        width: 500
        height: 242
    }

    // Right driver-seat status.
    Text {
        x: 846
        y: 176
        text: "Driver Seat"
        color: "#1d3557"
        font.pixelSize: 16
        font.weight: Font.DemiBold
    }

    Rectangle {
        x: 846
        y: 228
        width: 96
        height: 1
        color: "#b5c9e2"
    }

    Text {
        x: 846
        y: 205
        text: backend.seatHeightFt.toFixed(1) + " ft"
        color: "#1463cf"
        font.pixelSize: 14
        font.weight: Font.DemiBold
    }

    Rectangle {
        x: 846
        y: 288
        width: 96
        height: 1
        color: "#b5c9e2"
    }

    Text {
        x: 846
        y: 265
        text: backend.seatAngleDeg + "°"
        color: "#1463cf"
        font.pixelSize: 14
        font.weight: Font.DemiBold
    }

    Rectangle {
        x: 918
        y: 213
        width: 24
        height: 1
        color: "#2f8df5"
    }

    Rectangle {
        x: 918
        y: 273
        width: 24
        height: 1
        color: "#2f8df5"
    }

    SeatVisual {
        x: 940
        y: 172
        width: 168
        height: 218
    }

    // Bottom-left fuel / gear / range strip.
    Item {
        x: 138
        y: 548
        width: 300
        height: 86

        Rectangle {
            id: fuelTrack
            x: 0
            y: 12
            width: 9
            height: 58
            radius: 4.5
            color: "#cfdcea"

            Rectangle {
                anchors.bottom: parent.bottom
                width: parent.width
                height: parent.height * Math.min(1, backend.rangeKm / 500)
                radius: 4.5
                gradient: Gradient {
                    GradientStop { position: 0; color: "#2f8df5" }
                    GradientStop { position: 1; color: "#7cc0ff" }
                }
            }
        }

        Text {
            x: -15
            y: -3
            text: "F"
            color: "#5b7597"
            font.pixelSize: 10
            font.weight: Font.DemiBold
        }

        Text {
            x: -15
            y: 66
            text: "E"
            color: "#5b7597"
            font.pixelSize: 10
            font.weight: Font.DemiBold
        }

        Text {
            x: 16
            y: 20
            text: "FUEL"
            color: "#6d86a7"
            font.pixelSize: 9
            font.weight: Font.DemiBold
            font.letterSpacing: 1.4
        }

        Rectangle {
            x: 62
            y: 8
            width: 48
            height: 48
            radius: 10
            color: "#c9d7e8"
            border.color: "#a9bed8"
            border.width: 1.5

            Text {
                anchors.centerIn: parent
                text: backend.gear
                color: "#657c9e"
                font.pixelSize: 27
                font.weight: Font.DemiBold
            }
        }

        Text {
            x: 128
            y: 10
            text: backend.rangeKm + " km"
            color: "#1d3557"
            font.pixelSize: 18
            font.weight: Font.DemiBold
        }

        Text {
            x: 128
            y: 37
            text: "RANGE"
            color: "#6d86a7"
            font.pixelSize: 9
            font.weight: Font.DemiBold
            font.letterSpacing: 1.5
        }
    }

    // Bottom-right EV / odometer strip.
    Item {
        x: 824
        y: 548
        width: 300
        height: 86

        Rectangle {
            x: 0
            y: 14
            width: 42
            height: 24
            radius: 12
            color: "#d5e3f3"
            border.color: "#adc5e1"
            border.width: 1.2

            Text {
                anchors.centerIn: parent
                text: "EV"
                color: "#2f7fe6"
                font.pixelSize: 12
                font.weight: Font.Bold
                font.letterSpacing: 1
            }
        }

        Text {
            x: 58
            y: 10
            text: backend.odometerKm + " km"
            color: "#1d3557"
            font.pixelSize: 18
            font.weight: Font.DemiBold
        }

        Text {
            x: 58
            y: 37
            text: "ODOMETER"
            color: "#6d86a7"
            font.pixelSize: 9
            font.weight: Font.DemiBold
            font.letterSpacing: 1.5
        }

        Rectangle {
            x: 190
            y: 20
            width: 58
            height: 12
            radius: 6
            color: "#cfdeee"
            border.color: "#adc5e1"
            border.width: 1

            Rectangle {
                x: 2
                y: 2
                width: 42
                height: 8
                radius: 4
                color: "#2f8df5"
            }

            Rectangle {
                x: 59
                y: 3
                width: 4
                height: 6
                radius: 2
                color: "#9ab3d0"
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 628
        text: "Welcoming for Qt Cockpit"
        color: "#ffffff"
        font.pixelSize: 21
        font.letterSpacing: 1.8
    }
}
