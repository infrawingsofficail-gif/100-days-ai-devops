#!/usr/bin/env bash
# Day 1: a four-station "kitchen line" for code: check -> test -> build -> deploy.
# If any station fails, the script stops and nothing is deployed.
set -euo pipefail
cd "$(dirname "$0")"

VERSION="$(git rev-parse --short HEAD 2>/dev/null || echo local)"

echo "== 1/4 CHECK: does the code compile? =="
python3 -m py_compile app.py test_app.py
echo "OK"

echo "== 2/4 TEST: taste before serving =="
if ! python3 -m unittest -v test_app.py; then
  echo "TEST FAILED: the plate never leaves the kitchen. Nothing deployed."
  exit 1
fi

echo "== 3/4 BUILD: pack the dish =="
mkdir -p dist
python3 -m zipfile -c "dist/bill-app-${VERSION}.zip" app.py
echo "built dist/bill-app-${VERSION}.zip"

echo "== 4/4 DEPLOY: serve it =="
rm -rf served/current
mkdir -p served/current
python3 -m zipfile -e "dist/bill-app-${VERSION}.zip" served/current
python3 served/current/app.py
echo "deployed version ${VERSION} to served/current"
echo "PIPELINE PASSED"
