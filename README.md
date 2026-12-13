# sbx-oc-rust-template

A Docker sandbox (`sbx`) starter template for **Rust 2024 Edition** development powered by **OpenCode** (`freecoderhub/sbx-oc-rust:latest`).

## What's Included

- `Cargo.toml` & `src/main.rs` - Minimal Rust 2024 Edition (`edition = "2024"`) Cargo starter crate.
- `.sbx/` - Sandbox runtime specification (`spec.yaml`) and cross-platform launch scripts (`run.sh` for Linux/macOS, `run.cmd` for Windows).
- `.opencode/` - Project-level OpenCode configuration (`opencode.json`).
- `AGENTS.md` - Session startup handshake, strict Test-Driven Development (TDD) workflow, and closed-loop `cargo fmt` / `cargo clippy` / `cargo test` rules.
- `RUST.md` - Idiomatic Rust coding conventions and API design guidelines.

## Quick Start

1. Create a new repository from this template via the GitHub UI (**Use this template**) or the GitHub CLI:

```bash
gh repo create my-rust-project --template freecoder/sbx-oc-rust-template --private --clone
cd my-rust-project
```

2. Launch the sandbox:

- **Linux / macOS**:

```bash
./.sbx/run.sh
```

- **Windows**:

```cmd
.sbx\run.cmd
```

The container boots `docker.io/freecoderhub/sbx-oc-rust:latest`, updates Ubuntu packages, Rust, and OpenCode (logging output to `/tmp/update_*.txt`), and launches `opencode --yolo` inside your workspace.

---

## Customization

### 1. Changing the Sandbox Timezone (e.g., Hong Kong)

By default, `.sbx/spec.yaml` sets the container timezone to `UTC`. To match your local timezone (for example, `Asia/Hong_Kong`), update both `setup.install` steps in `.sbx/spec.yaml`:

```yaml
    - description: "Update Installation"
      user: "0"
      command: |
        ( /usr/bin/apt-get update &&
          /usr/bin/apt-get upgrade -y &&
          ln -sf /usr/share/zoneinfo/Asia/Hong_Kong /etc/localtime &&
          echo "Asia/Hong_Kong" > /etc/timezone
        ) > /tmp/update_ubuntu.txt 2>&1
```

And update the persistent environment export at the bottom of `.sbx/spec.yaml`:

```yaml
        export TZ="Asia/Hong_Kong"
```

### 2. Adding a Local OpenAI-Compatible Model (e.g., SGLang)

`.opencode/opencode.json` ships empty so you can configure your preferred provider or local inference endpoint. To point OpenCode at a local SGLang server, populate `.opencode/opencode.json`:

```json
{
  "$schema": "https://opencode.ai",
  "model": "sglang/Qwen/Qwen4-35B-A3B-FP8",
  "provider": {
    "sglang": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "SGLang Local",
      "options": {
        "baseURL": "http://192.168.0",
        "apiKey": "n/a"
      },
      "models": {
        "Qwen/Qwen4-35B-A3B-FP8": {
          "name": "Qwen4-35B-A3B-FP8 (500k)",
          "reasoning": true,
          "tool_call": true,
          "limit": {
            "context": 500000,
            "output": 65536
          }
        }
      }
    }
  }
}
```

Adjust `baseURL`, the model ID, and `limit` values to match your local inference server.

### 3. Publishing Ports (Optional)

If you build a web service inside the sandbox and need host port forwarding, pass `--publish` to `sbx run` in `.sbx/run.sh` and `.sbx/run.cmd`:

```sh
sbx run \
    --name "$sandbox_name" \
    --publish 0.0.0.0:4321:4321 \
    "$script_dir" \
    "$working_dir"
```

## License

MIT — see `LICENSE` for details.
