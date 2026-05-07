# Changelog

All notable changes to this project are documented here.

## [0.2.2] — 2026-05-07

### Changed
- **Renamed profile** `lin-chem-eng` → `chieh-ting-lin` (using Prof. Lin's actual English name).
- Renamed example files to match: `lin_paper_excerpts.md` → `paper_excerpts.md` (inside profile) and `chieh_ting_lin_excerpts.md` (top-level `examples/`).
- Updated all references across SKILL.md, workflow files, profile cross-refs, README, docs, examples, and verify scripts.

### Migration
- If you installed v0.2.1 or earlier: re-run `bash INSTALL.sh` (or `.\INSTALL.ps1` on Windows). It cleanly replaces the old `lin-chem-eng` folder with the new `chieh-ting-lin` folder.
- Routing still works the same — students still say "我是化工系" and get routed correctly. Only the internal profile name changed.

## [0.2.1] — 2026-05-07

### Fixed
- Corrected Chinese name of Prof. Lin in `profiles/chieh-ting-lin/profile.md`: 林志庭 → 林玠廷 (English name "Chieh-Ting Lin" was already correct).

## [0.2.0] — 2026-05-07

### Added
- **Three new profiles** to support more academic departments:
  - `social-science-default` — sociology, political science, psychology (quantitative), economics, anthropology, public policy. APA + IMRaD conventions.
  - `humanities-default` — literature, history, philosophy, cultural studies, religious studies, art history. Argumentative essay + Chicago/MLA conventions.
  - `cs-default` — computer science, software engineering, ML, systems, security, HCI. ACM/IEEE conventions, ablation-driven evaluation.
- Each profile includes: `profile.md` + `style-guide/{voice,anti-ai,transitions}.md` + `scoring/rubric.md` + 5–6 templates + 3 term-banks + `examples/synthetic_excerpts.md`.
- Updated `workflow/00_intake.md` with bilingual (zh + en) keyword routing table covering 30+ field synonyms.
- Per-profile calibration honesty disclosure during onboarding (author-anchored vs convention-anchored).

### Changed
- Profile system now supports 4 fully-built profiles + 1 generic fallback (was 1 + generic in v0.1.0).
- `SKILL.md` description updated to advertise all 4 profiles.

### Notes
- The 3 new profiles are **convention-anchored** (calibrated against APA/MLA/Chicago/ACM published genre conventions), not author-anchored like `chieh-ting-lin` (which uses 4 of Prof. Lin's papers). This is disclosed at runtime.
- Sub-area specializations (e.g. `cs-systems`, `humanities-history`) welcome via PR.

## [0.1.0] — 2026-05-07

### Added
- Initial release.
- `paper-mentor` skill: universal 4-phase mentor flow (research direction → literature → writing → scoring) with profile system.
- `chieh-ting-lin` profile (v0.1 default): modeled after Prof. Chieh-Ting Lin (NCHU), tuned for chemistry / chemical engineering / materials science.
- `chem-paper-search` skill: Semantic Scholar + WebSearch paper discovery.
- `chem-nlm-helper` skill: NotebookLM CLI + MCP integration.
- Cross-platform installers (`INSTALL.sh` for macOS/Linux, `INSTALL.ps1` for Windows).
- Bilingual README (English + Traditional Chinese).
- 100-point, 6-dimension grading rubric calibrated against Ivy League standards.
- 9-rule writing DNA distilled from Prof. Lin's 4 representative papers.
- 3 writing modes (Socratic / co-writing / pure validation).
