# Task Manager (Rust)

A simple CLI todo app using serde_json and clap.

## Concepts
- Structs with derive macros
- File I/O with `std::fs`
- JSON with `serde`
- CLI parsing with `clap`
- Error handling with `anyhow` or `thiserror`

## Steps
1. Define `Task` with `Serialize`/`Deserialize` derives.
2. Use `clap` for subcommands: `add`, `list`, `done`, `delete`.
3. Read/write `tasks.json` using `serde_json`.
4. Return `Result<T, Box<dyn Error>>` or use `anyhow`.

## Build & Run
```bash
cargo run -- add "Learn Rust"
cargo run -- list
