# tigr-filewatcher

File and directory change watcher for Tigr. Delivers `create`, `modify`, `delete` and `rename` events for files and subdirectories inside a watched path.

## Install

```sh
daomai install tigr-filewatcher
```

## Import

```python
import filewatcher
```

## Quick start

```python
import filewatcher

# Start watching the current directory (recursive by default).
handle: i64 = filewatcher.watch_start(".")

# Wait up to 5 seconds for one event.
ev: filewatcher.WatchEvent = filewatcher.watch_poll(handle, i64(5000))
if ev.kind != "":
    print(ev.kind, ev.path)

# Drain all pending events at once.
events: list[filewatcher.WatchEvent] = filewatcher.watch_poll_all(handle, i64(1000))
for ev2 in events:
    if ev2.kind == "rename":
        print("renamed", ev2.old_path, "->", ev2.path)
    else:
        print(ev2.kind, ev2.path)

# Release resources when done.
filewatcher.watch_stop(handle)
```

## API

```
WatchEvent: { kind str, path str, old_path str }
# kind: "create", "modify", "delete", "rename"
# old_path is set only for "rename" events.

def watch_start(path str, recursive bool=True) -> i64
    # Returns a watcher handle, or -1 on error.

def watch_stop(handle i64) -> None
    # Releases the watcher and all its resources.

def watch_poll(handle i64, timeout_ms i64) -> WatchEvent
    # Returns the next event, or WatchEvent("","","") on timeout.

def watch_poll_all(handle i64, timeout_ms i64) -> list[WatchEvent]
    # Drains all pending events; waits up to timeout_ms for the first one.
```

## Backends

| Platform | Mechanism |
| --- | --- |
| Windows x64 | `ReadDirectoryChangesW` with overlapped I/O (kernel32.dll) |
| Linux x64 | `inotify` (libc) |

The Linux backend registers the top-level directory. Inotify does not recurse natively; events inside newly created subdirectories are not automatically tracked. The Windows backend uses `FILE_FLAG_BACKUP_SEMANTICS | FILE_FLAG_OVERLAPPED` and covers the full subtree when `recursive=True`.

## Origin

Ported from the design of the [`notify`](https://github.com/notify-rs/notify) crate (MIT / Apache-2.0).

The upstream license text is in `LICENSE-UPSTREAM`. Keep it and its copyright notice in every release.
