import QtQuick

Item {
    id: root

    // Stylized seat side view for the driver-seat status card.
    Rectangle {
        x: 76
        y: 24
        width: 55
        height: 38
        radius: 14
        gradient: Gradient {
            GradientStop { position: 0; color: "#ffffff" }
            GradientStop { position: 1; color: "#c7d8ec" }
        }
        border.color: "#abc4e1"
        border.width: 1.5
        rotation: -5
        transformOrigin: Item.Bottom
    }

    Rectangle {
        x: 68
        y: 55
        width: 72
        height: 119
        radius: 20
        rotation: -8
        transformOrigin: Item.Bottom
        gradient: Gradient {
            GradientStop { position: 0; color: "#ffffff" }
            GradientStop { position: 0.5; color: "#edf4fb" }
            GradientStop { position: 1; color: "#bfd4ea" }
        }
        border.color: "#9fb9d8"
        border.width: 1.8
    }

    Rectangle {
        x: 74
        y: 68
        width: 8
        height: 91
        radius: 4
        rotation: -8
        transformOrigin: Item.Bottom
        color: "#2f8df5"
        opacity: 0.85
    }

    Rectangle {
        x: 15
        y: 160
        width: 135
        height: 38
        radius: 17
        gradient: Gradient {
            GradientStop { position: 0; color: "#ffffff" }
            GradientStop { position: 1; color: "#c6d9ee" }
        }
        border.color: "#9fb9d8"
        border.width: 1.8
    }

    Rectangle {
        x: 33
        y: 190
        width: 79
        height: 18
        radius: 7
        color: "#afc7e2"
        border.color: "#91aed1"
        border.width: 1
    }

    // Steering wheel / column hint.
    Rectangle {
        x: 12
        y: 105
        width: 56
        height: 56
        radius: 28
        color: "transparent"
        border.color: "#19385e"
        border.width: 6
        rotation: -13
    }

    Rectangle {
        x: 2
        y: 128
        width: 38
        height: 8
        radius: 4
        color: "#19385e"
        rotation: 8
    }
}
