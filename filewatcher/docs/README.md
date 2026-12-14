# filewatcher documentation

- [Watching a directory](watching.md): start, poll, stop, and the API
- [Events](events.md): event kinds, paths, renames and moves
- [Limitations and troubleshooting](troubleshooting.md)

## Platforms

| Platform | Status | Mechanism |
| --- | --- | --- |
| Windows x64 | supported | `ReadDirectoryChangesW` with overlapped I/O (`kernel32.dll`) |
| Linux x64 | not active, untested; planned for v0.2.0 | `inotify` (libc), in [`watch_linux.tg`](../watch_linux.tg) |

`import filewatcher` always loads the Windows backend. It needs the `win32` package from `tigr-win32`.

## Origin

The design follows the [`notify`](https://github.com/notify-rs/notify) crate (MIT / Apache-2.0). Its source code was not copied; this is an independent implementation in Tigr. The attribution notice is in [LICENSE-UPSTREAM](../LICENSE-UPSTREAM). Keep it and its copyright notice in every release.
