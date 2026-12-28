#!/usr/bin/env bash
# Day 2 of 100 Days of AI DevOps: checks the 3 tasks from make-house.sh.
set -uo pipefail
cd "$(dirname "$0")"

pass=0
fail=0
ok()  { echo "PASS  $1"; pass=$((pass + 1)); }
bad() { echo "FAIL  $1"; echo "      hint: $2"; fail=$((fail + 1)); }

if [ ! -d house ]; then
  echo "No house yet. Run ./make-house.sh first."
  exit 1
fi

if [ -x house/garage/start-car.sh ]; then
  ok "start-car.sh is runnable"
else
  bad "start-car.sh is not runnable" "chmod u+x house/garage/start-car.sh"
fi

if [ -n "$(find house/locker/secret.txt \( -perm -g=r -o -perm -o=r -o -perm -g=w -o -perm -o=w \))" ]; then
  bad "secret.txt can be read or changed by other users" "chmod 600 house/locker/secret.txt"
else
  ok "secret.txt is locked (only you)"
fi

if cmp -s house/kitchen/shopping-list.txt house/bedroom/shopping-list.txt; then
  ok "shopping list copied to the bedroom"
else
  bad "no shopping list in the bedroom" "cp house/kitchen/shopping-list.txt house/bedroom/"
fi

echo "----"
echo "$pass passed, $fail failed"
if [ "$fail" -eq 0 ]; then
  echo "HOUSE CHECK PASSED"
else
  exit 1
fi
