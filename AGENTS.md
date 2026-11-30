# GTM strategy playbook

This repo is the team's go-to-market playbook. It's packaged as Agent Skills (`skills/*/SKILL.md`, the open SKILL.md format), so it works in Claude Code and in any other tool that reads skills. The repo root is also a Claude Code plugin and a single-plugin marketplace (`.claude-plugin/`).

## Layout

| Folder | What's in it |
|---|---|
| `skills/gtm-business/` | Business profiles, one file per business in `profiles/` |
| `skills/gtm-outreach/` | How we write messages: principles, channel rules, follow-ups, checklist, swipe file |
| `skills/gtm-wildcards/` | Unconventional plays, one card per play in `tactics/`, with an index in `SKILL.md` |
| `skills/gtm-campaign/` | Combining plays and messages into multi-touch campaigns |
| `skills/gtm-capture/` | How new knowledge gets added to all of the above |
| `scripts/install-skills.sh` | Links the skills into another tool's skills folder |

## Rules for editing

- **Each skill folder is self-contained.** A skill may link only to files inside its own folder, using relative paths. To use another skill's knowledge, tell the agent to load that skill by name. Never link into another skill's folder. This is what keeps each skill portable when it's copied on its own. The one exception is `gtm-capture`, which is explicitly about editing this repo and uses repo-root paths.
- **SKILL.md frontmatter has only `name` and `description`.** `name` must match the folder name. Keep the description specific about when to use the skill, since that's what the agent matches requests against.
- **Keep SKILL.md short.** Put the detail in `references/`, `tactics/` or `profiles/` so it's only loaded when needed.
- **Keep the index tables current:** plays in `skills/gtm-wildcards/SKILL.md`, businesses in `skills/gtm-business/SKILL.md`.
- **Don't add a `version` to `.claude-plugin/plugin.json` or `marketplace.json`.** Without one, installs track git commits, so every merged change reaches teammates on their next update. With one, nobody gets changes until it's bumped.
- **Validate before committing** if Claude Code is installed: `claude plugin validate .`
- **Write the way the playbook says to write:** plain, specific, no filler. Mark made-up examples as "illustrative". Never present invented results as real ones.
- **No prospect contact details and no secrets.**
