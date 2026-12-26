#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source ../expect-failure.sh
expect_failure "java.lang.ArrayIndexOutOfBoundsException" java Overflow.java
