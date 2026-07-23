# Phase 0 execution contract

Phase 0 proves that ModernShell can own native desktop surfaces without
forking KWin, changing the host desktop, or committing to a final visual
design. It ends with a reproducible shell runtime in the Fedora reference VM.

## Runtime topology

```text
Fedora user session
├── KWin Wayland
│   ├── input, outputs, windows, composition, frame scheduling
│   └── layer-shell protocol
├── modern-shell --panel
├── modern-shell --dock
└── system services exposed through stable Linux APIs / D-Bus
```

Panel and dock run as separate processes during 0.x. A crash in one surface
must not remove the other, and neither process owns compositor policy. Shared
system state will be exposed through small C++ models with explicit interfaces;
QML owns presentation and interaction state only.

## Execution sequence

### 0.1 — Runtime substrate

- Build Qt 6/QML shell with CMake and Ninja.
- Place panel and dock through Wayland layer-shell.
- Keep the laboratory, panel, and dock as independent QML surfaces.
- Smoke-test every surface without a graphical session.
- Run both native surfaces without modifying Plasma configuration.

Exit condition: all three surfaces build and load independently on the host and
in the Fedora VM.

### 0.2 — Read-only system state

- Introduce typed C++ models for session, outputs, clock, network, audio, power,
  and active workspace state.
- Prefer stable system D-Bus APIs and Wayland protocols.
- Keep unavailable services explicit; the UI must degrade without inventing
  state.
- Add unit tests for parsing and state transitions before binding final UI.

Exit condition: the laboratory can display live state without shell commands in
QML and without depending on Plasma widgets.

### 0.3 — Applications and actions

- Index freedesktop desktop entries and preserve provider metadata.
- Launch applications through a narrow service interface.
- Model pinned, running, active, and urgent application states separately.
- Add policy for one default application per responsibility; Ghostty is the
  terminal default, not a hard dependency of the shell runtime.

Exit condition: a test launcher can enumerate and open applications, while bad
desktop files or missing icons cannot crash the shell.

### 0.4 — Product interaction contract

- Translate the approved HTML design into shared QML components and tokens.
- Define keyboard, pointer, touch, focus, accessibility, scaling, and reduced-
  motion behavior for every component.
- Validate at 100%, 125%, 150%, and 200% scale.
- Add real blur only behind a capability check and retain an opaque fallback.

Exit condition: the approved design behaves consistently on the reference VM
and physical hardware.

### 0.5 — Reproducible Fedora integration

- Package ModernShell as RPMs from source.
- Add a development session entry without replacing Fedora KDE.
- Pin official Fedora dependencies and document each third-party source.
- Measure startup, idle memory/CPU, frame pacing, and failure recovery.

Exit condition: a clean Fedora KDE installation can install, launch, test, and
remove ModernShell without leaving user configuration behind.

## Current gate

**0.1 Runtime substrate completed on 2026-07-22.** The separated laboratory,
panel, and dock build and pass their smoke tests on the CachyOS host and Fedora
44 reference VM. The native panel and dock also start successfully against the
Fedora Wayland session.

Work now continues in **0.2 Read-only system state**. Visual content inside the
surfaces remains scaffolding and is not a product-design decision.

The first two 0.2 slices are complete. `RuntimeContext` exposes session type,
desktop, Qt platform, host identity, Wayland status, and clock state.
`OutputModel` exposes connected outputs, geometry, physical metadata, scale,
refresh rate, orientation, and primary-output state through a typed, read-only
C++ list model backed by Qt's public `QGuiApplication` and `QScreen` APIs.

The output model has unit coverage for unavailable, add/remove, primary-output,
and metric-change transitions. Its unit test and all three independent surface
smoke tests pass on CachyOS and Fedora 44.

## Deferred decisions

- Final component geometry, color, typography, glass treatment, and motion.
- Whether panel and dock later share one supervisor process.
- A custom compositor or KWin fork.
- ISO branding and installer integration.

These decisions require evidence from the running shell or the approved design;
Phase 0 does not guess them.
