#!/usr/bin/env bash
set -euo pipefail

THEME="theme_gruvbox.fish"
PASS=0
FAIL=0

# check_pass: expects grep to find the pattern (exit 0 = pass)
check_pass() {
    local desc="$1"
    local pattern="$2"
    if grep -q "$pattern" "$THEME"; then
        echo "PASS: $desc"
        PASS=$((PASS + 1))
    else
        echo "FAIL: $desc"
        FAIL=$((FAIL + 1))
    fi
}

# check_absent: expects grep to NOT find the pattern (exit 1 = pass)
check_absent() {
    local desc="$1"
    local pattern="$2"
    if grep -q "$pattern" "$THEME"; then
        echo "FAIL: $desc"
        FAIL=$((FAIL + 1))
    else
        echo "PASS: $desc"
        PASS=$((PASS + 1))
    fi
}

# 1. Theme file exists
if [ -f "$THEME" ]; then
    echo "PASS: theme file exists"
    PASS=$((PASS + 1))
else
    echo "FAIL: theme file exists"
    FAIL=$((FAIL + 1))
    echo "STOP: theme file missing"
    exit 1
fi

# 2. Required functions defined
FUNCS="theme_gruvbox set_theme_base set_theme_dark_hardest set_theme_palette set_theme_ls_colors __set_color"
for fn in $FUNCS; do
    grep -q "^function $fn" "$THEME"
    if [ $? -eq 0 ]; then
        echo "PASS: function $fn defined"
        PASS=$((PASS + 1))
    else
        echo "FAIL: function $fn defined"
        FAIL=$((FAIL + 1))
    fi
done

# 3. No mode or contrast arguments (hardest only)
check_absent "no mode argument (hardest only)" "set -l mode"
check_absent "no contrast argument (hardest only)" "set -l contrast"

# 4. Dark background (pure black)
check_pass "dark background set to pure black" "set -l bg '00/00/00'"

# 5. LS_COLORS present
check_pass "LS_COLORS present for ls output" "LS_COLORS"

# 6. Red-team: no personal paths
check_absent "no personal /home/reza paths" "/home/reza"
check_absent "no miniconda references" "miniconda"
check_absent "no google-cloud references" "google-cloud"

# 7. Red-team: no secret/token patterns
check_absent "no secret/token patterns in theme" "token"
check_absent "no secret/token patterns in theme" "secret"
check_absent "no secret/token patterns in theme" "password"
check_absent "no secret/token patterns in theme" "api_key"
check_absent "no secret/token patterns in theme" "pat_"

# 8. Only one shebang line (first line)
shebang_count=$(grep -c "^#!" "$THEME" || true)
if [ "$shebang_count" -le 1 ]; then
    echo "PASS: only one shebang line (first line)"
    PASS=$((PASS + 1))
else
    echo "FAIL: only one shebang line (first line)"
    FAIL=$((FAIL + 1))
fi

echo ""
echo "Results: $PASS passed, $FAIL failed"

if [ "$FAIL" -gt 0 ]; then
    exit 1
fi
exit 0
