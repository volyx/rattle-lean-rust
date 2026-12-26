#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$PWD/../.tools/aeneas:$HOME/.cargo/bin:$PATH"
cargo test --locked --test green
charon cargo --preset=aeneas
aeneas -backend lean -dest ../lean verified_math.llbc
