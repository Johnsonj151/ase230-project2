#!/bin/bash
set -euo pipefail

BASE="http://localhost:8000/api"
BODY=$(mktemp)
trap 'rm -f "$BODY"' EXIT

check() {
    local expected="$1"
    local method="$2"
    local endpoint="$3"
    shift 3

    status=$(curl -sS -o "$BODY" -w "%{http_code}" \
        -X "$method" \
        -H "Accept: application/json" \
        "$@" "$BASE/$endpoint")

    if [ "$status" = "$expected" ]; then
        echo "PASS: $method /$endpoint ($status)"
    else
        echo "FAIL: $method /$endpoint ($status, expected $expected)"
        cat "$BODY"
        exit 1
    fi
}

# Public endpoints
check 200 GET games
check 200 GET games/1
check 200 GET games/genre/Action
check 200 GET games/platform/PC
check 200 GET games/rating/M
check 200 GET games/search/Skyrim
check 200 GET games/recent
check 404 GET games/999999

# Missing and invalid tokens
check 401 POST games
check 401 POST games -H "Authorization: Bearer invalid"

# Login
check 200 POST login \
    -H "Content-Type: application/json" \
    -d '{"email":"demo@example.com","password":"password123"}'

TOKEN=$(python3 -c 'import json,sys; print(json.load(sys.stdin)["token"])' < "$BODY")

# Validation
check 422 POST games \
    -H "Authorization: Bearer $TOKEN" \
    -H "Content-Type: application/json" \
    -d '{}'

# Create a game
check 201 POST games \
    -H "Authorization: Bearer $TOKEN" \
    -H "Content-Type: application/json" \
    -d '{"title":"Test Game","genre":"Action","platform":"PC","rating":"T","release_year":2026}'

ID=$(python3 -c 'import json,sys; print(json.load(sys.stdin)["id"])' < "$BODY")

# Update the game
check 200 PUT "games/$ID" \
    -H "Authorization: Bearer $TOKEN" \
    -H "Content-Type: application/json" \
    -d '{"title":"Updated Test Game"}'

# Delete the game
check 200 DELETE "games/$ID" \
    -H "Authorization: Bearer $TOKEN"

check 404 GET "games/$ID"

# Logout and verify revoked token
check 200 POST logout \
    -H "Authorization: Bearer $TOKEN"

check 401 POST games \
    -H "Authorization: Bearer $TOKEN"

echo "ALL API TESTS PASSED"
