#!/bin/bash
set -euo pipefail

BASE_URL="http://127.0.0.1:8080/nexus-coffee"

echo "=== NEXUS COFFEE SMOKE TEST ==="

echo "[1/3] Frontend validation"
curl -fsS --max-time 10 "$BASE_URL/" | grep -F 'Nexus Coffee | Student Demo'
echo "PASS: Frontend"

echo "[2/3] Valid order"
curl -fsS --max-time 10 -d 'drink=Latte&quantity=2' "$BASE_URL/order" | grep -F '"totalCents":900'
echo "PASS: Valid order"

echo "[3/3] Invalid quantity"
STATUS=$(curl -sS --max-time 10 -o /dev/null -w '%{http_code}' -d 'drink=Latte&quantity=0' "$BASE_URL/order")
test "$STATUS" = "400"
echo "PASS: Invalid quantity rejected"

echo "=== ALL SMOKE TESTS PASSED ==="
