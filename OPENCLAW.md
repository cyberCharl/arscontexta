# OpenClaw Adaptation

This branch adapts `arscontexta` from its original Claude Code packaging into an OpenClaw skill suite.

## What Changed

- Claude Code packaging was removed: the plugin manifest directory, `hooks/`, and `agents/` are gone.
- Skills remain in-repo under `skills/` and `skill-sources/`, but now use OpenClaw frontmatter and deployment targets.
- Plugin-root environment variable references were replaced with `${ARSCONTEXTA_ROOT}` and each skill now explains how to resolve it.
- Context-file generation was adapted to `self/domain.md` via `generators/domain-md.md`.
- Hook references were removed from generated platform behavior. Where relevant, the docs now note a future cron-based equivalent as TODO.
- Interactive question-tool references were removed. OpenClaw skills should ask the user directly in the chat session.

## Mapping

| Original Claude Code concept | OpenClaw |
|---|---|
| Plugin root env var | `${ARSCONTEXTA_ROOT}` resolved to `/home/clawdysseus/odyssey/repos/arscontexta` |
| Interactive question tool | Ask in chat naturally |
| `Bash` | `exec` |
| `Glob`, `Grep` | `exec` with shell globbing or grep |
| `Read`, `Write`, `Edit` | Same names |
| `context: fork` | Preserved as metadata comment with note: invoke via `sessions_spawn` |
| Platform detection | Removed; platform is always `openclaw` |
| Context-file generation | `self/domain.md` generation |
| `.claude/skills/` install path | In-repo skills deployed via symlink to `~/odyssey/skills/` |
| Hook system | Removed for now; future cron equivalents are TODO |

## Deploy

Run:

```bash
./deploy.sh
openclaw gateway restart
```

`deploy.sh` creates or updates symlinks from the repo skill sources into `~/odyssey/skills/`.

## Invoke

OpenClaw reads these skills by name when the task matches their descriptions. The deployed names are:

- `kg-setup`
- `kg-add-domain`
- `kg-ask`
- `kg-health`
- `kg-help`
- `kg-recommend`
- `kg-architect`
- `kg-reseed`
- `kg-tutorial`
- `kg-upgrade`
- `kg-reduce`
- `kg-reflect`
- `kg-reweave`
- `kg-verify`
- `kg-pipeline`
- `kg-ralph`
- `kg-seed`
- `kg-tasks`
- `kg-stats`
- `kg-graph`
- `kg-next`
- `kg-learn`
- `kg-remember`
- `kg-rethink`
- `kg-refactor`
- `kg-validate`

## Notes

- QMD semantic search references remain intact and valid.
- The adaptation preserves methodology, phases, and output structures; only platform-specific behavior changed.
