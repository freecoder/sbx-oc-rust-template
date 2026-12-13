#!/bin/sh
set -eu

# Get the directory where this script lives
script_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

# Get the parent directory (equivalent to ..)
working_dir="$(dirname -- "$script_dir")"

sandbox_name="sbx-oc-rust-sandbox"

# Always remove the sandbox on exit (even on Ctrl+C or non-zero exit)
cleanup() {
    sbx rm --force "$sandbox_name" >/dev/null 2>&1 || true
}
trap cleanup EXIT

# Run the sandbox command (sandbox kit as first positional arg, workspace second)
sbx run \
    --name "$sandbox_name" \
    --publish 0.0.0.0:4321:4321 \
    "$script_dir" \
    "$working_dir"

