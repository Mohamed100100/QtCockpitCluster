import QtQuick

Canvas {
    id: root

    property real scanPosition: 0
    antialiasing: true

    onScanPositionChanged: requestPaint()

    NumberAnimation on scanPosition {
        from: 0
        to: 1
        duration: 2800
        loops: Animation.Infinite
        easing.type: Easing.InOutSine
    }

    onPaint: {
        var ctx = getContext("2d")
        var w = width
        var h = height
        ctx.clearRect(0, 0, w, h)
        if (w <= 0 || h <= 0)
            return

        ctx.save()
        ctx.scale(w / 520, h / 260)

        function bodyPath() {
            ctx.beginPath()
            ctx.moveTo(72, 202)
            ctx.bezierCurveTo(54, 190, 56, 170, 76, 159)
            ctx.bezierCurveTo(102, 146, 138, 144, 168, 141)
            ctx.bezierCurveTo(196, 110, 238, 91, 298, 91)
            ctx.bezierCurveTo(354, 91, 398, 111, 430, 138)
            ctx.bezierCurveTo(454, 142, 482, 149, 494, 167)
            ctx.bezierCurveTo(505, 182, 498, 198, 478, 202)
            ctx.lineTo(72, 202)
            ctx.closePath()
        }

        // Soft ground shadow.
        var shadow = ctx.createRadialGradient(272, 232, 8, 272, 232, 200)
        shadow.addColorStop(0, "rgba(24, 67, 124, 0.30)")
        shadow.addColorStop(0.55, "rgba(24, 67, 124, 0.12)")
        shadow.addColorStop(1, "rgba(24, 67, 124, 0)")
        ctx.fillStyle = shadow
        ctx.beginPath()
        ctx.ellipse(272, 231, 198, 18, 0, 0, Math.PI * 2)
        ctx.fill()

        // Car body.
        bodyPath()
        var bodyGradient = ctx.createLinearGradient(0, 88, 0, 212)
        bodyGradient.addColorStop(0, "#ffffff")
        bodyGradient.addColorStop(0.55, "#f2f8ff")
        bodyGradient.addColorStop(1, "#cadff5")
        ctx.fillStyle = bodyGradient
        ctx.fill()

        // Blue scanner clipped to the car body.
        ctx.save()
        bodyPath()
        ctx.clip()
        var scanX = 55 + root.scanPosition * 420
        var scanGradient = ctx.createLinearGradient(scanX - 75, 0, scanX + 75, 0)
        scanGradient.addColorStop(0, "rgba(26, 125, 255, 0)")
        scanGradient.addColorStop(0.44, "rgba(26, 125, 255, 0.10)")
        scanGradient.addColorStop(0.50, "rgba(26, 125, 255, 0.42)")
        scanGradient.addColorStop(0.56, "rgba(26, 125, 255, 0.10)")
        scanGradient.addColorStop(1, "rgba(26, 125, 255, 0)")
        ctx.fillStyle = scanGradient
        ctx.fillRect(0, 70, 520, 160)
        ctx.restore()

        bodyPath()
        ctx.strokeStyle = "#93b9e6"
        ctx.lineWidth = 2.2
        ctx.stroke()

        // Windows.
        ctx.beginPath()
        ctx.moveTo(170, 138)
        ctx.bezierCurveTo(196, 116, 236, 102, 286, 102)
        ctx.bezierCurveTo(324, 102, 360, 116, 386, 137)
        ctx.closePath()
        var windowGradient = ctx.createLinearGradient(240, 100, 250, 145)
        windowGradient.addColorStop(0, "#7aa7d8")
        windowGradient.addColorStop(0.25, "#274e7d")
        windowGradient.addColorStop(1, "#17355c")
        ctx.fillStyle = windowGradient
        ctx.fill()
        ctx.strokeStyle = "rgba(255,255,255,0.75)"
        ctx.lineWidth = 1.7
        ctx.stroke()

        // Window pillar and body accents.
        ctx.strokeStyle = "rgba(225, 240, 255, 0.9)"
        ctx.lineWidth = 3
        ctx.beginPath()
        ctx.moveTo(282, 104)
        ctx.lineTo(292, 137)
        ctx.stroke()

        ctx.strokeStyle = "rgba(255, 255, 255, 0.85)"
        ctx.lineWidth = 2
        ctx.beginPath()
        ctx.moveTo(110, 166)
        ctx.bezierCurveTo(220, 154, 340, 154, 452, 166)
        ctx.stroke()

        // Door seams.
        ctx.strokeStyle = "rgba(87, 125, 174, 0.35)"
        ctx.lineWidth = 1.4
        ctx.beginPath()
        ctx.moveTo(226, 144)
        ctx.bezierCurveTo(232, 164, 230, 186, 224, 200)
        ctx.moveTo(350, 144)
        ctx.bezierCurveTo(356, 164, 354, 186, 350, 200)
        ctx.stroke()

        // Head and tail lights.
        ctx.fillStyle = "#3f8cff"
        ctx.beginPath()
        ctx.ellipse(476, 166, 10, 4, -0.15, 0, Math.PI * 2)
        ctx.fill()
        ctx.fillStyle = "rgba(24, 122, 255, 0.55)"
        ctx.beginPath()
        ctx.ellipse(83, 170, 9, 4, 0.1, 0, Math.PI * 2)
        ctx.fill()

        // Wheels.
        function wheel(x, y) {
            ctx.beginPath()
            ctx.arc(x, y, 42, 0, Math.PI * 2)
            ctx.fillStyle = "rgba(172, 199, 231, 0.72)"
            ctx.fill()

            ctx.beginPath()
            ctx.arc(x, y, 35, 0, Math.PI * 2)
            var tire = ctx.createRadialGradient(x - 8, y - 10, 4, x, y, 36)
            tire.addColorStop(0, "#304d6d")
            tire.addColorStop(0.60, "#182d48")
            tire.addColorStop(1, "#0d1d31")
            ctx.fillStyle = tire
            ctx.fill()

            ctx.beginPath()
            ctx.arc(x, y, 23, 0, Math.PI * 2)
            var rim = ctx.createLinearGradient(x - 20, y - 20, x + 22, y + 22)
            rim.addColorStop(0, "#f8fbff")
            rim.addColorStop(0.45, "#a9c4e2")
            rim.addColorStop(1, "#4c7ba7")
            ctx.fillStyle = rim
            ctx.fill()
            ctx.strokeStyle = "rgba(23, 56, 92, 0.65)"
            ctx.lineWidth = 1.5
            ctx.stroke()

            ctx.strokeStyle = "rgba(20, 53, 85, 0.55)"
            ctx.lineWidth = 2.4
            for (var i = 0; i < 5; i++) {
                var a = i * Math.PI * 2 / 5 - Math.PI / 2
                ctx.beginPath()
                ctx.moveTo(x + Math.cos(a) * 5, y + Math.sin(a) * 5)
                ctx.lineTo(x + Math.cos(a) * 21, y + Math.sin(a) * 21)
                ctx.stroke()
            }

            ctx.beginPath()
            ctx.arc(x, y, 6.5, 0, Math.PI * 2)
            ctx.fillStyle = "#1b4b85"
            ctx.fill()
        }

        wheel(161, 203)
        wheel(402, 203)

        // Scanner line glow.
        ctx.strokeStyle = "rgba(45, 138, 255, 0.42)"
        ctx.lineWidth = 5
        ctx.beginPath()
        ctx.moveTo(scanX, 76)
        ctx.lineTo(scanX, 214)
        ctx.stroke()

        ctx.restore()
    }
}
