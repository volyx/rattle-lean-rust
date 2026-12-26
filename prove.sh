#!/bin/bash
# prove.sh CRATE: proves one library crate of rattle/ with the unofficial Apple silicon port. Exit 0 only if it is proved.
cd "$(dirname "$0")" || exit 2
name=$(basename "$1"); root=rattle/$1
# Prove it again each time; only the standard library comes from the cache.
rm -rf "build/prove/$1/work"; mkdir -p "build/prove/$1"
.tools/run-sandboxed .tools/rattle-mpe/src/rattle/tools/prove/rattle-prove --prove-only \
  --output "build/prove/$1/out" --work "build/prove/$1/work" "$name=$root,core"
