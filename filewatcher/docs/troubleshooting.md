# Limitations and troubleshooting

[Index](README.md)

## A valid handle but no events

`watch_start` expects a directory. Given the path of a **file**, it still returns a positive handle, but no events ever arrive. Watch the parent directory and compare `ev.path` instead.

With `recursive=False`, changes inside subdirectories are not reported.

## `watch_start` returns -1

The directory could not be opened, for example because it does not exist or access is denied.

## Missing events

Changes are collected in a 64 KB buffer. If more happens between polls than it can hold, Windows returns no records for that batch and the module drops it without reporting an error. Poll often, and rescan the directory if you must not miss anything.

## `print` rejects the handle

The handle is an `i64`, which `print` does not accept. Print `int(handle)`.

## Threads

The module keeps its watchers in unsynchronised global lists. Use it from one thread.

## Linux

Linux is not supported yet; see [Platforms](README.md#platforms).
