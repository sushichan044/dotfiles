# AGENTS.md

This is a dotfiles repository managed by chezmoi. Look up chezmoi docs with context7.

- `private/` is a git submodule holding sensitive data.
- `.agents/` is the source of the global agent configuration. chezmoi symlinks it into each tool (`~/.claude/`, `~/.codex/`, `~/.config/opencode/`, `~/.copilot/`, `~/.agents/`).
- Changes to `home/dot_claude/settings.json.tmpl` take effect only after `chezmoi apply`, which the user runs.

## Script (JavaScript tooling)

- `vp check`: Run formatter, linter, type checker.
- `vp check --fix`: Run formatter, linter, type checker with auto-fix where possible.
- `vp run test`: Run test suite.
