# Watching a directory

[Index](README.md)

Call `watch_start` on a directory, poll the returned handle, and call `watch_stop` when done. Changes are recorded from the moment `watch_start` returns; you collect them by polling. Nothing runs a callback for you.

## A polling loop

This program watches the current directory for about ten seconds.

```tigr
import filewatcher

def main() -> None:
    handle: i64 = filewatcher.watch_start(".")
    if int(handle) == -1:
        print("cannot watch this directory")
        return
    for i in range(10):
        events: list[filewatcher.WatchEvent] = filewatcher.watch_poll_all(handle, i64(1000))
        for ev in events:
            if ev.kind == "rename":
                print("renamed", ev.old_path, "->", ev.path)
            else:
                print(ev.kind, ev.path)
    filewatcher.watch_stop(handle)

main()
```

## Only the top level

Subdirectories are watched by default. Pass `False` as the second argument to watch only the directory itself.

```tigr
import filewatcher

def main() -> None:
    handle: i64 = filewatcher.watch_start(".", False)
    if int(handle) == -1:
        print("cannot watch this directory")
        return
    ev: filewatcher.WatchEvent = filewatcher.watch_poll(handle, i64(2000))
    if ev.kind == "":
        print("nothing changed")
    else:
        print(ev.kind, ev.path)
    filewatcher.watch_stop(handle)

main()
```

## API

| Function | Result |
| --- | --- |
| `watch_start(path: str, recursive: bool = True) -> i64` | A handle greater than 0, or -1 if the path cannot be opened. |
| `watch_poll(handle: i64, timeout_ms: i64) -> WatchEvent` | The next event. `kind` is `""` on timeout or for an unknown or stopped handle. |
| `watch_poll_all(handle: i64, timeout_ms: i64) -> list[WatchEvent]` | The collected events. The list is empty on timeout or for an unknown or stopped handle. |
| `watch_stop(handle: i64) -> None` | Releases the watcher. Calling it again does nothing. |

Timeouts are in milliseconds. A timeout of 0 or less checks without waiting; there is no "wait forever" value.

Each handle is independent, and several handles may watch the same directory.

## `watch_poll` and `watch_poll_all`

`watch_poll` returns one event per call. It waits only when no event is already queued.

`watch_poll_all` first waits up to `timeout_ms` for new changes, **even if events are already queued**, then makes two more checks without waiting and returns everything collected. It is not guaranteed to empty the system's buffer in one call, so keep calling it in a loop.

See [Events](events.md) for what the returned values contain.
