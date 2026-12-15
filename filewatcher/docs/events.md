# Events

[Index](README.md)

A `WatchEvent` has three string fields.

| Field | Content |
| --- | --- |
| `kind` | `"create"`, `"modify"`, `"delete"` or `"rename"`; `""` means no event |
| `path` | The path given to `watch_start`, followed by the entry's path below it. For a rename, the new path. |
| `old_path` | For a rename, the previous path. Empty for other kinds. |

`path` is built from the string you passed to `watch_start`: watch a relative directory and you get relative paths.

## What to expect

- One operation can produce several events. Writing a new file typically gives `create` followed by `modify`.
- `modify` also covers changes that leave the content alone, such as attributes, timestamps and security settings.
- Renaming within a directory gives one `rename`. Moving an entry from one directory to another gives `delete` for the old path and `create` for the new one, even when both are inside the watched tree.

## Example

This program creates, renames and deletes a file in the current directory and prints the events. It uses the file helpers of `tigr_win32`, and it overwrites then removes `demo.txt` and `renamed.txt`, so run it in an empty directory.

```tigr
import filewatcher
from win32.file import write_file, rename_over, remove_file

def show(handle: i64) -> None:
    events: list[filewatcher.WatchEvent] = filewatcher.watch_poll_all(handle, i64(1000))
    for ev in events:
        print(ev.kind, ev.path, ev.old_path)

def main() -> None:
    handle: i64 = filewatcher.watch_start(".")
    if int(handle) == -1:
        print("cannot watch this directory")
        return
    write_file("demo.txt", [104, 105])
    show(handle)
    rename_over("demo.txt", "renamed.txt")
    show(handle)
    remove_file("renamed.txt")
    show(handle)
    filewatcher.watch_stop(handle)

main()
```
