## 1. Goal

Fix terminal sample SVG spacing (reduce gap between prompt and command), delete old GitHub repo, push clean repo to new URL `https://github.com/rezasabooni/fishshell-theme`, keep MIT license, use spec-engine plan, remove all Claude/cached contributor data.

## 2. Inputs

- Local repo at /home/reza/Projects/fish-gruvbox-theme
- Current terminal-sample.svg — gap between prompt and command is too wide (125px)
- New GitHub repo: https://github.com/rezasabooni/fishshell-theme (user will delete old repo)
- Current license: MIT (appropriate, keep it)
- All files already clean (no personal data, no Claude references, 20 tests pass)

## 3. Outputs

- Fixed assets/terminal-sample.svg — prompt and command close together like real terminal
- New GitHub repo at rezasabooni/fishshell-theme with all clean files
- MIT license retained
- All 20 tests pass
- Commit history clean (only user name, no Claude/Anthropic)

## 4. Constraints & Assumptions ([assumption] marked)

- [assumption] MIT license is appropriate for a shell theme (permissive, simple)
- [assumption] Real terminal gap between prompt end and command start is ~5-10px
- [assumption] User will delete old repo on GitHub.com before I push to new repo
- [assumption] Fine-grained token has push access to new repo

## 5. Step-by-Step Plan

T-001 — Fix terminal-sample.svg spacing
  Output: reduce gap between prompt text and command start from 125px to ~10px
  Check: valid XML, prompt and command close together

T-002 — Verify test.sh still passes (20/20)
  Output: all tests pass
  Check: exit code 0

T-003 — Commit all changes locally
  Output: new commit, clean history
  Check: git status clean

T-004 — User deletes old GitHub repo (rezasabooni/fish-gruvbox-theme) via GitHub.com
  Output: old repo removed
  Check: user confirms deletion

T-005 — Add remote for new repo (rezasabooni/fishshell-theme) and push
  Output: new repo created/pushed with all clean files
  Check: push succeeds, files visible on new repo

T-006 — Verify new repo has no Claude contributor data
  Output: git log shows only user name
  Check: no Co-Authored-By, no Claude/anthropic in history

## 6. Edge Cases & Error Handling

- If push to new repo fails: check remote auth, token permissions
- If old repo not deleted: new repo URL is different so no conflict
- If terminal spacing still off: adjust x-coordinate further

## 7. JSON Tracker Summary

Steps tracked in this spec document.

## 8. Final Deliverable & Success Criteria

- Terminal sample SVG with correct spacing (prompt close to command)
- New repo at rezasabooni/fishshell-theme pushed with all files
- MIT license retained
- All tests pass
- No Claude contributor data anywhere
