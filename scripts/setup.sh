#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v opam >/dev/null 2>&1; then
  echo "Error: opam is not installed."
  echo "Install it first: https://opam.ocaml.org/doc/Install.html"
  exit 1
fi

OPAM_ROOT="$(opam var root 2>/dev/null || echo "${OPAMROOT:-$HOME/.opam}")"
if [ ! -d "$OPAM_ROOT" ]; then
  echo "Error: opam has not been initialized yet."
  echo "Run 'opam init' once, then re-run ./scripts/setup.sh."
  exit 1
fi

if ! opam repo list --all --short | grep -qx "rocq-released"; then
  echo "Adding rocq-released opam repository..."
  opam repo add --dont-select rocq-released https://rocq-prover.org/opam/released
fi

opam update

HAS_DEV_SETUP=0
if opam install --help=plain 2>/dev/null | grep -q -- "--with-dev-setup"; then
  HAS_DEV_SETUP=1
fi

if [ ! -d "$ROOT_DIR/_opam" ]; then
  echo "Creating local _opam switch (this may take a few minutes the first time)..."
  if [ "$HAS_DEV_SETUP" -eq 1 ]; then
    opam switch create . --deps-only --with-dev-setup -y
  else
    opam switch create . --deps-only -y
    opam install -y "vsrocq-language-server>=2.5"
  fi
  opam repo add rocq-released https://rocq-prover.org/opam/released --set-default=false || true
else
  echo "Local _opam switch already exists; ensuring dependencies are installed..."
  if [ "$HAS_DEV_SETUP" -eq 1 ]; then
    opam install . --deps-only --with-dev-setup -y
  else
    opam install . --deps-only -y
    opam install -y "vsrocq-language-server>=2.5"
  fi
fi

echo "Verifying Rocq proofs with Dune..."
opam exec -- dune build

echo ""
echo "Setup complete!"
echo "  - Activate in your shell: eval \$(opam env)"
echo "  - Open in VS Code and install the recommended VSRocq extension (rocq-prover.vsrocq)."
