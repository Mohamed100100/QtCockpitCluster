# QtCockpitCluster

> **Project type:** Qt 6 / QML digital instrument cluster HMI for an automotive cockpit.
>
> **Goal:** build a driver-focused cluster with a startup system check, animated gauges, navigation/ADAS visualization, and a scalable fixed-resolution HUD layout.

---

## Screenshots

![System check screen with animated car scan, lamp/wheel checklist and driver seat status](screenshots/system-check.png)

*Startup system check — progress, animated vehicle scan, lamp/wheel checklist and driver-seat status.*

![Drive screen with speed and power gauges, navigation panel and road visualization](screenshots/drive.png)

*Drive screen — speed and power gauges, navigation prompt, road/ADAS view and gear/odometer strip.*

---

## Overview

The cluster has two full-screen states driven by `ClusterBackend`:

1. **System check** — starts on launch, fills from `0 %` to `100 %`, shows a scanning car animation and driver-seat data, then switches to the drive screen.
2. **Drive HUD** — shows speed, power, navigation distance, road view, gear selector, trip, odometer and ambient temperature.

All telemetry is currently simulated in C++ so the UI can be developed and tested without a vehicle bus. The visual stage is authored at **1200 × 675** and scaled uniformly to fit any window size.

```text
ClusterBackend (C++ / Q_PROPERTY + QTimer)
        │
        ├── screen = "check"  ──► SystemCheckScreen
        │                           ├── CarVisual (Canvas)
        │                           ├── SeatVisual
        │                           └── fuel / gear / range / odometer strip
        │
        └── screen = "drive"  ──► DriveScreen
                                    ├── GaugeArc × 2 (QtQuick.Shapes)
                                    ├── RoadView (Canvas)
                                    └── navigation / trip / gear strip
```

---

## Features

- **System-check startup flow** with automatic `0 → 100 %` progress, animated car scan, checklist and driver-seat values.
- **System-ready handoff** — shows `SYSTEM READY` briefly, then opens the drive screen and selects gear `D`.
- **Animated speed and power gauges** drawn with `QtQuick.Shapes` (`Shape`, `ShapePath`, `PathArc`).
- **Canvas-rendered vehicle scan** with a moving blue scanner clipped to the car body.
- **Canvas-rendered road / ADAS view** with moving lane dashes, lane highlights and a top-down car.
- **Responsive fixed-design stage** — 1200 × 675 design canvas scaled with `Math.min(width / 1200, height / 675)`.
- **Live clock** in the drive status bar (`HH:mm`).
- **Space shortcut** to skip or replay the system check.
- **Demo start-screen override** through `CLUSTER_START_SCREEN=drive`.

---

## Project structure

```text
QtCockpitCluster/
├── CMakeLists.txt          # appCockpitCluster executable + QML module QtCockpitCluster
├── main.cpp                # QGuiApplication, ClusterBackend context property, QML engine
├── clusterbackend.h        # Q_PROPERTY / Q_INVOKABLE API and timers
├── clusterbackend.cpp      # system-check state machine, clock, demo telemetry
├── Main.qml                # fixed 1200×675 stage, screen cross-fade, background
├── SystemCheckScreen.qml   # startup check panel, checklist, seat + bottom strip
├── DriveScreen.qml         # speed/power gauges, navigation, gear/odometer HUD
├── GaugeArc.qml            # reusable Shape/ShapePath arc gauge
├── CarVisual.qml           # Canvas side-profile car + scanner animation
├── SeatVisual.qml          # stylized driver seat and steering column
├── RoadView.qml            # Canvas road, lane dashes and top-down car
└── screenshots/
    ├── system-check.png
    └── drive.png
```

---

## How it works

### Backend state

`ClusterBackend` exposes QML-facing properties such as `speedKmh`, `powerKwh`, `rangeKm`, `odometerKm`, `tripKm`, `gear`, `systemCheckProgress`, `systemReady` and `screen`. A repeating `QTimer` steps the check progress by one every 55 ms; at `100` it sets `systemReady`, waits 900 ms, then switches to `drive`.

`Q_INVOKABLE` methods `skipSystemCheck()`, `restartSystemCheck()` and `showDriveScreen()` control the flow from the UI or launch environment.

### Gauges

`GaugeArc` is a reusable component with `value`, `minimumValue`, `maximumValue`, `unit`, `caption` and `accentColor`. It computes polar coordinates with `Math.cos` / `Math.sin` and draws a track arc plus an active arc using `ShapePath` and `PathArc`.

### Canvas visuals

- `CarVisual` draws the car body, windows, wheels and shadow with `Context2D` paths and gradients. A `NumberAnimation` drives `scanPosition`; each change calls `requestPaint()`, and the scanner gradient is clipped to the car body path.
- `RoadView` draws the receding road, lane markings, top-down car and sensing halo. A looping animation moves `drivePhase` so the dashed lane markers scroll toward the viewer.

### Fixed stage scaling

`Main.qml` keeps a `stage` item at 1200 × 675 and centers/scales it inside the window. This keeps the HUD proportions identical at different window sizes while the window itself can still be resized.

---

## Controls

| Input | Action |
|---|---|
| `Space` | On the check screen: skip to the drive screen. On the drive screen: replay the system check. |
| `CLUSTER_START_SCREEN=drive` | Start directly on the drive screen (useful for UI review). |

Example:

```bash
CLUSTER_START_SCREEN=drive ./appCockpitCluster
```

---

## Build and run

### Requirements

- Qt 6.8 or newer (`qt_standard_project_setup(REQUIRES 6.8)`)
- CMake 3.16+
- Qt modules: `Qt6::Quick`, `Qt6::QuickControls2`, `Qt6::QuickLayouts`
- C++17 compiler

`QtQuick.Shapes` is used through the `QtQuick.Shapes` QML import; the `Qt6::Quick` module pulls in the required Qt Quick runtime.

### Command line (Linux)

```bash
cmake -S . -B /tmp/build-cluster \
      -G Ninja \
      -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x/gcc_64
cmake --build /tmp/build-cluster
/tmp/build-cluster/appCockpitCluster
```

---

## New topics compared with `ITI_QT_WS`

The following are not covered (or only mentioned in passing) in the existing workspace curriculum and are exercised in this project:

- **`Canvas` and `Context2D` custom drawing** — immediate-mode painting with paths, `bezierCurveTo`, `quadraticCurveTo`, gradients, clipping and `requestPaint()`.
- **`QtQuick.Shapes` vector paths** — `Shape`, `ShapePath`, `PathArc`, `PathCubic` and `PathLine` for resolution-independent gauges and accents.
- **Animation-driven canvas repainting** — binding a `NumberAnimation` to a property and calling `requestPaint()` on change.
- **Fixed-design-stage scaling** — authoring a 1200 × 675 HUD and scaling it uniformly inside a resizable window.
- **Automotive cluster screen flow** — startup system check → system-ready handoff → live drive HUD, with simulated telemetry.

Existing workspace topics reused here include `Q_PROPERTY`, `Q_INVOKABLE`, signals and slots, `QTimer`, `Behavior` animations, anchors/layout, gradients, and reusable QML components.

---

## Notes

- Telemetry values are demo data; there is no CAN/vehicle-bus connection yet.
- The interface is inspired by modern digital instrument-cluster references and uses a light blue/silver visual theme.
