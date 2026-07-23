# Development machine baseline

Captured on 2026-07-22 before the first ModernShell implementation.

| Layer | Observed value |
|---|---|
| Host OS | CachyOS Linux |
| Session | KDE on Wayland (`wayland-0`) |
| Kernel | `7.1.3-2-cachyos` |
| CPU | Intel Core i5-12600KF, 10 cores / 16 threads |
| Memory | 31 GiB usable |
| GPU | Intel Arc B580 (Battlemage G21) |
| GPU driver | `xe` |
| OpenGL | Mesa 26.1.5, OpenGL 4.6 |
| Qt | 6.11.1 |
| KWin | 6.7.3 |
| Primary output | 2560×1440 at 260 Hz, scale 1 |
| Secondary output | 2560×1440 at 180 Hz, scale 1, portrait geometry |

This is an environment inventory, not yet a performance result. Phase 0 still
needs repeatable cold-start, memory, idle CPU, frame-time, and input-latency
measurements on the Fedora reference VM and on physical hardware.

Regenerate a current inventory with:

```bash
bash ./tools/collect-baseline.sh
```
