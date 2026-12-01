# Structure check — GitHub standards for private development

Date: 2026-12-02
Project: fish-gruvbox-theme (personal fish shell Gruvbox theme)

## Goal

Ensure the repo has GitHub-standard files and markdown records (plan.md + results/) for development, while keeping this **private development** — it must **not** be pushed to GitHub.

## GitHub standards files

| File | Status | Notes |
|------|--------|-------|
| `README.md` | present | User guide, setup, usage, project structure |
| `LICENSE` | present | MIT License (Copyright 2026 reza) |
| `plan.md` | present | Roadmap with phases (Stabilization, Enhancement, Maintenance) |
| `agent.md` | present | Agent knowledge base + rules + private GitHub workflow |
| `results/` | present | Now contains markdown result files |
| `skins/` | present | Empty directory for future skin definitions |
| `theme_gruvbox.fish` | present | Main theme function (light/dark, contrast levels) |
| `config.fish` | present | Fish configuration + theme initialization |
| `fish_frozen_theme.fish` | present | Fish 4.3+ theme variable migration |
| `.gitignore` | added | Protects private dev artifacts from any future push |

## Theme function API

```
theme_gruvbox [MODE] [CONTRAST]
```

MODE: `light` or `dark` (default: `light`)
CONTRAST: `soft` | `medium` | `hard` | `hardest` (default: `medium`)

## Verification

After any edit, must verify:
- `theme_gruvbox light` works
- `theme_gruvbox dark` works
- No syntax errors in fish functions
- Color codes valid (`RR/GG/BB` format)

## Private development rule

- No GitHub remote configured.
- Nothing pushed to GitHub.
- Selective local commits only; `.git/` kept intact.
