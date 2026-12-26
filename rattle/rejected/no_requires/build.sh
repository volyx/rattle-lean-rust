#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../../expect-failure.sh
expect_failure "overflow_sub-result" ../../../prove.sh rejected/no_requires
