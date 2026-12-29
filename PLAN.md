## 1. Goal

Change README title from `# fish-gruvbox-theme` to `# fishshell-theme`, research GitHub protocols for where to write author name (Reza Sabooni), and add name in appropriate places per GitHub conventions.

## 2. Inputs

- Local repo at /home/reza/Projects/fish-gruvbox-theme
- Current README title: `# fish-gruvbox-theme`
- Target README title: `# fishshell-theme`
- Author name: Reza Sabooni
- GitHub username: rezasabooni
- New repo URL: https://github.com/rezasabooni/fishshell-theme

## 3. Outputs

- README.md title changed to `# fishshell-theme`
- Author name (Reza Sabooni) added in appropriate GitHub protocol locations
- All files pushed to new GitHub repo
- All 20 tests still pass

## 4. Constraints & Assumptions ([assumption] marked)

- [assumption] GitHub protocols for author name: Git commit author (already set), README author section, LICENSE copyright holder, GitHub profile bio
- [assumption] Best practice: keep author name in README and LICENSE copyright, not scattered everywhere
- [assumption] Do not add personal paths, emails, or sensitive contact info
- [assumption] MIT license is appropriate

## 5. Step-by-Step Plan

T-001 — Change README title from `# fish-gruvbox-theme` to `# fishshell-theme`
  Output: line 1 of README reads `# fishshell-theme`
  Check: grep confirms title change

T-002 — Add author name section to README.md
  Output: brief author credit (Reza Sabooni, GitHub: rezasabooni)
  Check: README contains author name

T-003 — Verify LICENSE copyright (currently no name, just year)
  Output: confirm LICENSE has no personal name (clean) or optionally add copyright holder
  Check: LICENSE file reviewed

T-004 — Run test.sh to verify no regression
  Output: 20 passed, 0 failed
  Check: exit code 0

T-005 — Commit and push to GitHub main
  Output: new commit, clean history
  Check: push succeeds

## 6. Edge Cases & Error Handling

- If push fails: check remote auth, retry
- If test fails: revert README change, fix, retry

## 7. JSON Tracker Summary

Steps tracked in this spec document.

## 8. Final Deliverable & Success Criteria

- README title is `# fishshell-theme`
- Author name (Reza Sabooni) in appropriate GitHub protocol locations
- All tests pass
- Commit pushed to GitHub main
