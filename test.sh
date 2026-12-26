#!/usr/bin/env bash
set -euo pipefail

THEME="theme_gruvbox.fish"
PASS=0
FAIL=0

check() {
    local desc="$1"
    local result="$2"
    if [ "$result" -eq 0 ]; then
        echo "PASS: $desc"
        PASS=$((PASS + 1))
    else
        echo "FAIL: $desc"
        FAIL=$((FAIL + 1))
    fi
}

if [ -f "$THEME" ]; then
    check "theme file exists" 0
else
    check "theme file exists" 1
    echo "STOP: theme file missing"
    exit 1
fi

FUNCS="theme_gruvbox __theme_gruvbox_base __theme_gruvbox_light __theme_gruvbox_dark __theme_gruvbox_palette __printf_color __theme_gruvbox_hardest_ls_colors"

for fn in $FUNCS; do
    grep -q "^function $fn" "$THEME"
    check "function $fn defined" $?
done

check_extra() {
    local desc="$1"
    local count="$2"
    if [ "$count" -le 1 ]; then
        echo "PASS: $desc ($count line)"
        PASS=$((PASS + 1))
    else
        echo "FAIL: $desc ($count lines, expected 1 for shebang)"
        FAIL=$((FAIL + 1))
    fi
}

check_extra "no comment lines (only shebang allowed)" "$(grep -c '^#' "$THEME")"

grep -q "LS_COLORS" "$THEME"
check "LS_COLORS present for hardest contrast" $?

echo ""
echo "Results: $PASS passed, $FAIL failed"

if [ "$FAIL" -gt 0 ]; then
    exit 1
fi
exit 0
