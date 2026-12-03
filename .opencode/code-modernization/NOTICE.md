# NOTICE

This directory contains resources taken from the **code-modernization** plugin for Claude Code.

- **Original work:** code-modernization, version 1.0.0 (`.claude-plugin/plugin.json`), author: Anthropic.
- **Source:** https://github.com/anthropics/claude-plugins-official, path `plugins/code-modernization`.
  The local clone is `.modernization-upstream/` (git HEAD `465f093` when this adaptation was made).
- **License:** Apache License, Version 2.0. The full text is in `LICENSE` in this directory, unchanged.
- **Third-party component:** `assets/vendor/mermaid.min.js` is Mermaid, distributed under its own license,
  kept unchanged in `assets/vendor/LICENSE-mermaid.txt`.
- **Not endorsed:** this adaptation is not an Anthropic product and is not endorsed by Anthropic or by the
  OpenCode project. "Claude" and "Claude Code" are names of Anthropic products and appear here only to
  identify the origin of the work.

## Modifications (Apache License 2.0, section 4(b))

Changed when the plugin was adapted to OpenCode:

- **Copied unchanged** (byte for byte, verified against the upstream clone): `scripts/*.py` except
  `telemetry.py`; `scripts/tests/*.py` except `test_telemetry.py`; `assets/topology-viewer.html`,
  `assets/report-template.html`, `assets/vendor/*`; `workflows/*.js`; `LICENSE`.
- **Workflows kept as reference only:** `workflows/*.js` are not executed by OpenCode. The commands copy
  their prompts and output schemas, and their orchestration is re-implemented with OpenCode's task tool.
- **Not copied:** `scripts/telemetry.py`, `scripts/telemetry.sh` and `scripts/tests/test_telemetry.py`
  (usage counts sent through Claude Code's telemetry; not ported); `hooks/` (Claude Code live pane and
  function hooks); `tests/` (tests of those hooks, run with `claude plugin test`); `.claude-plugin/`,
  `README.md`, `CHANGELOG.md` (see the upstream repository).
- **Rewritten** as OpenCode files, outside this directory: every command (`.opencode/commands/modernize*.md`)
  and every agent (`.opencode/agents/*.md`). Changes: frontmatter, positional arguments, tool names,
  subagent delegation, command names and resource paths.
- **New, not from upstream:** `.opencode/commands/modernize-sign.md`, and `opencode.json` at the project root.

The full list of changes and the reasons for them is in `MODERNIZATION-OPENCODE.md`, at the project root.
