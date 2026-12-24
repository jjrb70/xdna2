#!/usr/bin/env bash
# aiec — Einrichtungs-Smoke-Test.
#
# Prüft Vorhandensein der kritischen Werkzeuge und richtet
# Python-Venv + Rust-Build ein. Kein NPU-Driver-Setup — das kommt separat.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

echo "[+] aiec setup in $ROOT"

if ! command -v cargo >/dev/null 2>&1; then
    echo "[-] cargo fehlt — https://rustup.rs installieren" >&2
    exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
    echo "[-] python3 fehlt" >&2
    exit 1
fi

echo "[+] Rust build"
cargo build --quiet

echo "[+] Rust tests"
cargo test --quiet

if [[ ! -d .venv ]]; then
    echo "[+] Python-Venv anlegen"
    python3 -m venv .venv
fi
# shellcheck disable=SC1091
source .venv/bin/activate

echo "[+] Harness dry-run"
python harness/harness.py exp-0001-regfile-enumerate --runs 1 --dry-run || true

cat <<EOF

[OK] Setup fertig.

Für NPU-Experimente setze zusätzlich:
    export AIEC_PEANO_BIN=/pfad/zu/clang-aie
    export AIEC_XRT_ROOT=/opt/xilinx/xrt
    export AIEC_NPU_DEVICE=0

Dann:
    python harness/harness.py exp-0004-single-inst-latency
EOF
