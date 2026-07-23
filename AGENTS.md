# ModernLinux agent entry point

Before changing code, read these files in order:

1. `README.md`
2. `docs/architecture.md`
3. `docs/phase-0-execution.md`
4. `docs/agent-handoff.md`
5. `docs/fedora-vm.md` when working with the reference VM

## Current direction

ModernLinux is a native, cohesive Linux desktop, not a macOS clone and not a
Plasma theme. ModernShell uses Qt 6/QML on Wayland with KWin as the reference
compositor during 0.x.

Phase 0.1 is complete. Work is currently in Phase 0.2: typed, read-only system
state. `RuntimeContext` is the first model. Continue with small C++ interfaces
backed by stable Linux, Wayland, or D-Bus APIs; QML owns presentation, not shell
commands or system discovery.

## Guardrails

- Do not decide or polish the final visual design. The owner is preparing an
  HTML design; existing panel and dock visuals are scaffolding only.
- Do not replace Plasma, fork KWin, create an ISO, or modify the host desktop.
- Keep panel, dock, and laboratory independently testable.
- Prefer official Fedora packages and stable upstream interfaces.
- Build outside the OneDrive workspace using the existing CMake presets.
- Test on the CachyOS host and Fedora reference VM in proportion to the change.
- Run visual VM checks on the second monitor, not the first.
- Never store local passwords, SSH private keys, or other credentials here.

## Required verification

```bash
cmake --preset dev
cmake --build --preset dev
ctest --preset dev --output-on-failure
```

All three smoke tests—laboratory, panel, and dock—must remain green.
