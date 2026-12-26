#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
./rust/build.sh
./lean/build.sh
