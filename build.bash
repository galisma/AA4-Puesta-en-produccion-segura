#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

go build -o build/app ./src

if [[ "${1:-}" == "run" ]]; then
    pkill -u "$(id -u)" -x app || true
    sleep 1
    exec nohup ./build/app 1>/dev/null 2>&1 &
fi