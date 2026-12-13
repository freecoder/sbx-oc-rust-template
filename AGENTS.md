# AGENTS.md

## Session Startup & Handshake
At the start of a new session, before making any changes:
1. **Load Guidelines**: Read `RUST.md` in the repository root and follow its conventions and checklist.
2. **Inspect Sandbox Updates**: Read `/tmp/update_ubuntu.txt`, `/tmp/update_rust.txt`, and `/tmp/update_opencode.txt` (if present) to verify what packages, Rust toolchains, and OpenCode versions were installed or updated during container setup.
3. **Familiarize Yourself with the Project**: Quickly inspect the repository structure and key files (`Cargo.toml`, `src/`, `tests/`, `README.md`, and `git status`) to understand the crate layout, dependencies, and current state.
4. **First-Turn Summary**: In your **first response only**, output a brief summary (5–8 concise bullet points) covering:
   - Key rules loaded from `AGENTS.md` and `RUST.md`
   - Sandbox environment updates and active tool versions from `/tmp/update_*.txt`
   - What you learned about the project's current structure and state
   Do not repeat this summary on subsequent turns.

## Environment & Sandbox
- You are running inside an isolated Linux container (`sbx-oc-rust`) with passwordless `sudo` for system package installs.
- Target **Rust 2024 Edition** (`edition = "2024"` in `Cargo.toml`).

## Test-Driven Development (TDD)
Always follow a strict **Red -> Green -> Refactor** loop for every feature or bug fix:
1. **Red**: Write a failing unit test (`#[cfg(test)]`) or integration test (`tests/`) that defines the expected behavior or reproduces the bug *before* writing implementation code. Run `cargo test` to confirm it fails for the right reason.
2. **Green**: Write the minimal, idiomatic Rust code needed to make the test pass. Run `cargo test` to confirm all tests pass.
3. **Refactor**: Clean up duplication, improve naming/types, and tighten ownership/borrowing while keeping all tests green.

## Core Workflow
1. **Plan & Scope**: Keep changes focused, minimal, and modular (`lib.rs` + modules, thin `main.rs`).
2. **Closed-Loop Verification**: After every cycle, run:
   - `cargo fmt`
   - `cargo clippy --all-targets -- -D warnings`
   - `cargo test`
   Do not consider a task complete until formatting, Clippy, and all tests pass with zero warnings.
3. **Dependencies**: Prefer standard library primitives first. When adding crates, verify Rust 2024 compatibility and avoid unmaintained dependencies.
4. **Error Handling & Safety**: Never introduce `.unwrap()` or `.expect()` in non-test code. Propagate errors cleanly with `?` and meaningful context. Avoid `unsafe` unless strictly necessary and documented with a `// SAFETY:` comment.
5. **Documentation**: Add `///` rustdoc comments on all public items, using `?` in doc examples.

## Git & Workspace Hygiene
- Never commit secrets, `.env` files, or build artifacts (`target/`).
- Leave the working tree clean of temporary or scratch files when finished.

