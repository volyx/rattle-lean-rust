#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
cd ../..
mkdir -p build
.tools/run-sandboxed .tools/rattle-mpe/src/rattle/tools/rattle-mac/build.sh rattle/bank.crates -o build/bank --prove
.tools/run-sandboxed build/bank
