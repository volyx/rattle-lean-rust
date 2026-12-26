# Source this helper from the examples that intentionally fail.
expect_failure() {
  local diagnostic=$1 output
  shift
  if output=$("$@" 2>&1); then
    printf '%s\nExpected the command to fail: %s\n' "$output" "$*" >&2
    return 1
  fi
  printf '%s\n' "$output"
  if [[ "$output" != *"$diagnostic"* ]]; then
    printf 'Missing expected diagnostic: %s\n' "$diagnostic" >&2
    return 1
  fi
  echo "Expected failure confirmed: $diagnostic"
}
