# Architecture contract — Phase 0

The canonical product architecture is maintained in Notion. This local file is
the engineering contract needed to keep implementation decisions honest.
The ordered implementation gates are defined in
[`phase-0-execution.md`](phase-0-execution.md).

## Stack

```text
Fedora reference image and package policy
└── Wayland protocol ecosystem
    └── KWin reference compositor (0.x and 1.0)
        └── ModernShell (Qt 6 / QML / C++)
            ├── panel and system surfaces
            ├── launcher and search
            ├── notifications and quick settings
            └── session and workspace controls
```

KWin owns composition, input routing, window placement, rendering, and protocol
implementation. ModernShell owns the visible desktop experience. The shell may
consume stable Wayland protocols and narrow KWin integrations, but product logic
must not be embedded in a downloaded Plasma theme.

## Repository boundaries

- `shell/src`: process startup, environment detection, protocol integration.
- `shell/qml`: declarative UI and interaction states.
- `shell/qml/Theme.qml`: the single source of truth for Phase 0 visual tokens.
- `tools`: reproducible developer entry points; never permanent user config.
- `docs`: decisions and measured evidence that must remain close to the code.

## Process boundary

During 0.x, the panel and dock are independent `modern-shell` processes. They
reuse the same compiled QML module and C++ services but own separate Wayland
surfaces. This isolates failures and prevents a presentation component from
becoming an implicit compositor. Cross-surface state must move through a typed
service boundary; it must not be synchronized through QML object references or
private Plasma widget APIs.

## Scaling contract

Geometry is expressed in Qt device-independent pixels. Physical pixels and
fractional scaling are compositor responsibilities. The shell must be tested at
100%, 125%, 150%, and 200%, across mixed-DPI and mixed-refresh outputs. No UI
component may assume a 96-DPI screen or a single monitor.

## Performance contract

- No continuous animation while the interface is idle.
- Translucency is optional; legibility and input behavior cannot depend on blur.
- Effects must have a low-power fallback.
- Startup, idle CPU, idle memory, frame pacing, and input latency are measured
  before optimization claims are accepted.

## Explicit non-goals for 0.x

- Forking or rewriting KWin.
- Shipping a complete Fedora image before the shell is reproducible as packages.
- Replacing every system application.
- Depending on private Plasma widget APIs for core shell behavior.
- Calling a translucent rectangle “liquid glass” without accessibility and
  performance behavior behind it.
