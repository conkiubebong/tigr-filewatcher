# tigr_filewatcher

Directory change watcher for Tigr: `create`, `modify`, `delete` and `rename` events for the entries of a watched directory and, by default, its subdirectories. Windows x64 only (`ReadDirectoryChangesW`); a Linux backend is in the source but not active.

## Install

`daomai install tigr_filewatcher` does not work yet: `update.json` lists no release. Until it does, clone this repository and [tigr_win32](https://github.com/conkiubebong/tigr_win32), and pass both to the compiler:

```
daomai run --path <tigr_filewatcher> --path <tigr_win32> app.tg
```

## Quick start

```tigr
import filewatcher

def main() -> None:
    handle: i64 = filewatcher.watch_start(".")
    if int(handle) == -1:
        print("cannot watch this directory")
        return
    print("change a file here within 5 seconds")
    ev: filewatcher.WatchEvent = filewatcher.watch_poll(handle, i64(5000))
    if ev.kind != "":
        print(ev.kind, ev.path)
    filewatcher.watch_stop(handle)

main()
```

## Imports

| Import | Gives | Pages |
|---|---|---|
| `filewatcher` | `watch_start`, `watch_poll`, `watch_poll_all`, `watch_stop`, `WatchEvent` | [Watching](filewatcher/docs/watching.md), [Events](filewatcher/docs/events.md) |

Full index: [filewatcher/docs/README.md](filewatcher/docs/README.md). Licence: [MIT](filewatcher/LICENSE-MIT) or [Apache-2.0](filewatcher/LICENSE-APACHE).
