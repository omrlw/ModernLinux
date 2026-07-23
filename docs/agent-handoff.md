# Agent handoff

Updated: 2026-07-22

## Product intent

ModernLinux aims to provide a fast, native, consistent Linux desktop with its
own identity. The desired qualities are calm spacing, predictable behavior,
clear iconography, high performance, optional glass effects with graceful
fallbacks, and one default application per responsibility. It must not become a
macOS clone or a collection of Plasma widgets and downloaded themes.

## Architecture decisions already made

- Fedora KDE 44 is the reference base and future packaging target.
- Wayland is the display protocol stack.
- KWin owns composition, input, outputs, window placement, and frame scheduling
  during 0.x and 1.0.
- ModernShell owns the desktop experience through Qt 6/QML/C++.
- Native panel and dock surfaces use LayerShellQt.
- Panel and dock run as separate processes during 0.x.
- The final design will be supplied as HTML and translated into shared QML
  components only after approval.
- Geometry uses Qt device-independent pixels; scaling belongs to the compositor.

## Implementation state

Phase 0.1 is complete:

- `modern-shell` builds with CMake/Ninja.
- Laboratory, panel, and dock are separate QML surface files.
- Panel and dock start as native Wayland layer-shell surfaces.
- Each surface has an isolated offscreen smoke test.
- Tests pass on the CachyOS host and Fedora 44 reference VM.

Phase 0.2 is active:

- `RuntimeContext` is a typed QML singleton implemented in C++.
- It exposes session type, desktop name, Qt platform, hostname, Wayland status,
  and a low-frequency clock.
- QML no longer discovers or simulates those values itself.
- `OutputModel` is a typed, read-only `QAbstractListModel` implemented in C++.
- Its `QtOutputProvider` uses the public `QGuiApplication`/`QScreen` API and
  reacts to output add/remove, primary-output, geometry, scale, orientation,
  and refresh-rate changes.
- Output roles expose connector, manufacturer, model, serial number, logical
  and available geometry, physical size, logical DPI, device pixel ratio,
  refresh rate, orientation, and primary state.
- No-output availability is explicit. The laboratory consumes primary output
  name and scale from the C++ singleton instead of Qt Quick's `Screen` object.
- A fake provider gives the model unit coverage for unavailable, add/remove,
  primary-output, and metric-change transitions.

The next bounded objective is the read-only network state model, followed by
audio and power. Keep provider code separate from QML and make unavailable data
an explicit state. Do not bind the work to final visuals yet.

## Reference VM state

- Libvirt URI: `qemu:///session`
- Domain: `modernlinux-fedora44`
- Fedora was updated and rebooted after installing the official development
  toolchain.
- Installed development stack includes CMake, Ninja, GCC C++, Qt 6 development
  packages, Extra CMake Modules, and LayerShellQt development files.
- Guest resolution was configured as 2560×1440 at scale 1.
- The shared repository tag is `modernlinux`; mount it read-only at
  `/mnt/modernlinux` and keep builds under `/var/tmp/modernlinux-local`.
- The output-model unit test and all three surface smoke tests pass in the VM.
- Plasma Login Manager currently fails to keep its user Wayland session running
  and returns to its greeter, leaving the SPICE console black. This is a VM
  graphical-session issue outside the output-model slice; restore that session
  before the next native visual VM check.
- Local credentials are deliberately not stored in this repository.
- Visual checks belong on the second physical monitor.

Host build output lives under `/var/tmp/modernlinux-$USER/build/dev`. Fedora
build output lives under `/var/tmp/modernlinux-local/build/dev`.

## Known non-product scaffolding

Colors, spacing, icon paths, labels, pinned applications, and the current panel
and dock composition are provisional. They validate process placement,
component loading, input states, and scaling only. Do not interpret them as an
approved design or invest time polishing them before the HTML direction exists.

## Immediate verification

From the host workspace:

```bash
cmake --preset dev
cmake --build --preset dev
ctest --preset dev --output-on-failure
```

Expected result: the three surface smoke tests pass. The current suite also
includes `modern-shell-outputmodel-unit`, so a complete Phase 0.2 run reports
four of four tests.
