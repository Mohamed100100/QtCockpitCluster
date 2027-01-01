import QtQuick

Canvas {
    id: root

    property real drivePhase: 0
    antialiasing: true

    onDrivePhaseChanged: requestPaint()

    NumberAnimation on drivePhase {
        from: 0
        to: 1
        duration: 1600
        loops: Animation.Infinite
        easing.type: Easing.Linear
    }

    function roundedRect(ctx, x, y, w, h, r) {
        r = Math.min(r, w / 2, h / 2)
        ctx.moveTo(x + r, y)
        ctx.lineTo(x + w - r, y)
        ctx.quadraticCurveTo(x + w, y, x + w, y + r)
        ctx.lineTo(x + w, y + h - r)
        ctx.quadraticCurveTo(x + w, y + h, x + w - r, y + h)
        ctx.lineTo(x + r, y + h)
        ctx.quadraticCurveTo(x, y + h, x, y + h - r)
        ctx.lineTo(x, y + r)
        ctx.quadraticCurveTo(x, y, x + r, y)
    }

    onPaint: {
        var ctx = getContext("2d")
        var w = width
        var h = height
        ctx.clearRect(0, 0, w, h)
        if (w <= 0 || h <= 0)
            return

        var cx = w / 2

        // Road glow.
        var road = ctx.createLinearGradient(0, h * 0.12, 0, h)
        road.addColorStop(0, "rgba(255,255,255,0)")
        road.addColorStop(0.30, "rgba(235,246,255,0.35)")
        road.addColorStop(1, "rgba(255,255,255,0.62)")
        ctx.fillStyle = road
        ctx.beginPath()
        ctx.moveTo(cx - w * 0.03, h * 0.12)
        ctx.lineTo(cx + w * 0.03, h * 0.12)
        ctx.lineTo(cx + w * 0.42, h)
        ctx.lineTo(cx - w * 0.42, h)
        ctx.closePath()
        ctx.fill()

        // Curved lane edges.
        ctx.lineCap = "round"
        ctx.lineWidth = 5
        ctx.strokeStyle = "rgba(255,255,255,0.82)"
        ctx.beginPath()
        ctx.moveTo(cx - w * 0.025, h * 0.18)
        ctx.bezierCurveTo(cx - w * 0.11, h * 0.42, cx - w * 0.19, h * 0.72, cx - w * 0.29, h)
        ctx.stroke()
        ctx.beginPath()
        ctx.moveTo(cx + w * 0.025, h * 0.18)
        ctx.bezierCurveTo(cx + w * 0.11, h * 0.42, cx + w * 0.19, h * 0.72, cx + w * 0.29, h)
        ctx.stroke()

        // Blue adaptive-lane highlights.
        ctx.lineWidth = 3.2
        ctx.strokeStyle = "rgba(47,141,245,0.85)"
        ctx.beginPath()
        ctx.moveTo(cx - w * 0.09, h * 0.31)
        ctx.quadraticCurveTo(cx - w * 0.16, h * 0.53, cx - w * 0.20, h * 0.66)
        ctx.stroke()
        ctx.beginPath()
        ctx.moveTo(cx + w * 0.09, h * 0.31)
        ctx.quadraticCurveTo(cx + w * 0.16, h * 0.53, cx + w * 0.20, h * 0.66)
        ctx.stroke()

        // Dashed lane markers.
        for (var i = 0; i < 4; i++) {
            var t = ((i + root.drivePhase) % 4) / 4
            var y = h * (0.30 + t * 0.70)
            var spread = w * (0.055 + 0.18 * t)
            ctx.strokeStyle = "rgba(255,255,255,0.75)"
            ctx.lineWidth = 3
            ctx.beginPath()
            ctx.moveTo(cx - spread * 0.45, y)
            ctx.lineTo(cx - spread * 0.45, y + h * 0.045)
            ctx.stroke()
        }

        // Top-down car.
        var carY = h * 0.55
        var carW = w * 0.17
        var carH = h * 0.25

        ctx.save()
        ctx.translate(cx, carY)
        ctx.shadowColor = "rgba(21, 68, 128, 0.32)"
        ctx.shadowBlur = 18
        ctx.shadowOffsetY = 12

        // Body.
        ctx.beginPath()
        roundedRect(ctx, -carW / 2, -carH / 2, carW, carH, 16)
        var body = ctx.createLinearGradient(-carW / 2, 0, carW / 2, 0)
        body.addColorStop(0, "#e6f1ff")
        body.addColorStop(0.55, "#ffffff")
        body.addColorStop(1, "#bdd6f2")
        ctx.fillStyle = body
        ctx.fill()
        ctx.strokeStyle = "#7fa9d8"
        ctx.lineWidth = 2
        ctx.stroke()
        ctx.shadowColor = "transparent"

        // Glass roof.
        ctx.beginPath()
        roundedRect(ctx, -carW * 0.32, -carH * 0.23, carW * 0.64, carH * 0.42, 10)
        var glass = ctx.createLinearGradient(0, -carH * 0.23, 0, carH * 0.19)
        glass.addColorStop(0, "#89b7e9")
        glass.addColorStop(0.45, "#234c7f")
        glass.addColorStop(1, "#163456")
        ctx.fillStyle = glass
        ctx.fill()
        ctx.strokeStyle = "rgba(255,255,255,0.65)"
        ctx.lineWidth = 1.5
        ctx.stroke()

        // Wheels.
        ctx.fillStyle = "#152b45"
        var wheelW = carW * 0.16
        var wheelH = carH * 0.15
        ctx.fillRect(-carW / 2 - wheelW * 0.25, -carH * 0.31, wheelW, wheelH)
        ctx.fillRect(carW / 2 - wheelW * 0.75, -carH * 0.31, wheelW, wheelH)
        ctx.fillRect(-carW / 2 - wheelW * 0.25, carH * 0.18, wheelW, wheelH)
        ctx.fillRect(carW / 2 - wheelW * 0.75, carH * 0.18, wheelW, wheelH)

        // Lights.
        ctx.fillStyle = "#3e91ff"
        ctx.beginPath()
        roundedRect(ctx, -carW * 0.34, -carH * 0.50, carW * 0.20, 5, 2)
        ctx.fill()
        ctx.beginPath()
        roundedRect(ctx, carW * 0.14, -carH * 0.50, carW * 0.20, 5, 2)
        ctx.fill()

        ctx.restore()

        // Blue sensing halo around the car.
        ctx.strokeStyle = "rgba(47,141,245,0.32)"
        ctx.lineWidth = 2
        ctx.beginPath()
        ctx.ellipse(cx, carY + carH * 0.06, carW * 1.18, carH * 0.86, 0, 0, Math.PI * 2)
        ctx.stroke()
    }
}
