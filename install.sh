#!/usr/bin/env bash

set -e

if ! command -v stow >/dev/null 2>&1; then
    echo "Error: GNU Stow is not installed."
    exit 1
fi

cd "$(dirname "$0")"

# Refresh existing links and add links for newly managed files/configs.
# This also lets renamed configs (such as nvim -> nvim_lazy) switch cleanly.
stow --restow home
