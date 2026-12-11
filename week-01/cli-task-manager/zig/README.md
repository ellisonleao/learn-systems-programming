# Task Manager (Zig)

A simple CLI todo app that persists tasks to a JSON file.

## Concepts
- Structs and arrays
- File I/O with `std.fs`
- JSON serialization with `std.json`
- Error unions (`!void`)

## Steps
1. Create a `Task` struct with `id`, `title`, `completed` fields.
2. Implement `add`, `list`, `done`, `delete` commands via CLI args.
3. Store tasks in `tasks.json` using `std.json.stringify`/`parse`.
4. Handle file-not-found errors gracefully.

## Build & Run
```bash
zig build
./zig-out/bin/task-manager add "Learn Zig"
./zig-out/bin/task-manager list
