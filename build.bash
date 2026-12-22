#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

go build -o build/app ./src

if [[ "${1:-}" == "run" ]]; then
    exec nohup ./build/app &>/dev/null &
fi