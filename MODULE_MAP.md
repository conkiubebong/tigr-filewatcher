# Module map

## Capabilities

Distribution `tigr-filewatcher` exposes `import filewatcher`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Start watching a path | `watch_start(path, recursive)` | windows-x64, linux-x64 |
| Stop and free resources | `watch_stop(handle)` | windows-x64, linux-x64 |
| Poll for one event | `watch_poll(handle, timeout_ms)` | windows-x64, linux-x64 |
| Drain all pending events | `watch_poll_all(handle, timeout_ms)` | windows-x64, linux-x64 |

## Source ownership

| File | Purpose |
| --- | --- |
| `filewatcher/__init__.tg` | Public API, registry, platform dispatch |
| `filewatcher/watch_win.tg` | Windows backend (ReadDirectoryChangesW + overlapped I/O) |
| `filewatcher/watch_linux.tg` | Linux backend (inotify) |

## Dependencies

- `tigr-win32` — Windows API bindings (win32.errors, win32.text); Windows target only.
