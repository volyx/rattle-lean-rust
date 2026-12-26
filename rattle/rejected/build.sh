#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
./no_requires/build.sh
./lazy_strong/build.sh
./midpoint/build.sh
