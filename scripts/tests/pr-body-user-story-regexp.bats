#!/usr/bin/env bats
# Same regression cases as mutwo-tools docs/fleet-github/tests (keep in sync).

setup() {
  PATTERN='As an? [^,]+, I want [^,]+, so that .+'
}
matches() {
  printf '%s' "$1" | grep -qiE "$PATTERN"
}

@test "user story: As a tester, I want things, so that x passes" {
  matches "As a tester, I want things, so that x"
}

@test "user story: operator + want with n passes" {
  matches "As an operator, I want the relay to catch mentions, so that x"
}

@test "user story: missing commas fails" {
  if matches "As a tester I want things so that x"; then
    echo "should not match"; return 1
  fi
}

@test "user story: comma inside want clause fails" {
  if matches "As a tester, I want a, b, so that x"; then
    echo "should not match"; return 1
  fi
}