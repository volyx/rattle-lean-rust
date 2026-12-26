#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
cd ..
export PATH="$HOME/.elan/bin:$PATH"
source ../../expect-failure.sh
lake build VerifiedMath
expect_failure "↑amount ≤ ↑alice" lake env lean rejected/NoEnough.lean
expect_failure "scalar_tac failed to prove" lake env lean rejected/Lazy.lean
expect_failure "↑low + ↑high ≤ U32.max" lake env lean rejected/Mid.lean
