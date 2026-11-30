# GTM strategy

Our go-to-market playbook, packaged so any AI agent can use it. It covers how we write messages, the unconventional plays we run (cake to an office, handwritten letters, objects in the mail, building something for a prospect before they ask), how we combine them into campaigns, and what we know about each of our businesses.

Each part is a skill in the open [Agent Skills](https://agentskills.io) format (a folder with a `SKILL.md`), so it works in Claude Code and in other tools that read skills. For Claude Code, the repo is also a plugin you can install in one step.

## What's inside

| Skill | Use it for |
|---|---|
| `gtm-business` | Profiles of our businesses: ICP, proof, voice, budget, what we've tried. Every other skill reads these. |
| `gtm-outreach` | Writing and critiquing messages: cold email, LinkedIn, X DMs, follow-ups, intro requests, voicemail, video scripts, card copy. |
| `gtm-wildcards` | The library of unconventional plays, one card per play, with how to run it, what to say, and logged results. |
| `gtm-campaign` | Combining plays and messages into a multi-touch plan for an account, a list or a launch. |
| `gtm-capture` | Saving new knowledge into this repo: a new play, a message that worked, a result, a business profile. Also has an interview mode. |

The agent picks the right skill from what you ask. For example:

- "Write a cold email to the head of support at Acme for Hermes, they just raised a Series B."
- "Give me three wild-card ideas to get a meeting with Acme's COO. Budget is $300."
- "Plan a three-week campaign for our top 10 accounts."
- "We sent cake to Acme's office on launch day and got a meeting. Log it."
- "Interview me about how I write cold emails and save what I say."

## Install

### Claude Code (plugin)

```bash
claude plugin marketplace add JaehoonSon/gtm-strategy
```

```bash
claude plugin install gtm-strategy@gtm-strategy
```

Or inside a session: `/plugin marketplace add JaehoonSon/gtm-strategy`, then `/plugin install gtm-strategy@gtm-strategy`. Skills show up as `/gtm-strategy:gtm-outreach` and so on, and Claude also uses them on its own when a request fits.

**Private repo:** Claude Code uses your existing git credentials. If you can `git clone` this repo you're fine. If not, run `gh auth login` and then `gh auth setup-git`, or set up an SSH key for GitHub.

**Updates:** the plugin has no version number on purpose, so you get every new commit. Pull updates with:

```bash
claude plugin marketplace update gtm-strategy
```

Or turn on auto-update for this marketplace under `/plugin` → Marketplaces. New content loads after `/reload-plugins` or a restart.

**Turn it on for a whole repo:** in another project's `.claude/settings.json`, add:

```json
{
  "extraKnownMarketplaces": {
    "gtm-strategy": {
      "source": { "source": "github", "repo": "JaehoonSon/gtm-strategy" },
      "autoUpdate": true
    }
  },
  "enabledPlugins": {
    "gtm-strategy@gtm-strategy": true
  }
}
```

Teammates get the marketplace after trusting the folder. Each person still installs the plugin once.

### Other tools (Codex, Cursor, Copilot, Gemini CLI, …)

Clone the repo and link the skills into the folder your tool reads skills from (check its docs for the path):

```bash
git clone https://github.com/JaehoonSon/gtm-strategy.git
```

```bash
gtm-strategy/scripts/install-skills.sh <your-tool's-skills-folder>
```

The skills are symlinked, so a `git pull` keeps every tool up to date. Add `--copy` for tools that don't follow symlinks. The same command with `~/.claude/skills` also works for Claude Code if you'd rather not use the plugin.

## Adding knowledge

This only gets better if we write down what we learn. Two ways:

1. **Tell the agent.** Work in a clone of this repo and say "log this", "add this play" or "interview me". The `gtm-capture` skill knows where everything goes and in what format, shows you the diff, and asks before committing.
2. **Edit by hand.** Copy a template and fill it in:
   - New business: `skills/gtm-business/profiles/_template.md`, then add a row to the table in `skills/gtm-business/SKILL.md`.
   - New play: `skills/gtm-wildcards/tactics/_template.md`, then add a row to the index in `skills/gtm-wildcards/SKILL.md`.
   - Message that worked: add an entry to `skills/gtm-outreach/references/examples.md`.

Then open a pull request. Once it's merged, everyone gets it on their next update.

The plays and examples that ship with the repo are a starting draft (marked "illustrative" where they're made up). Replace them with what's worked for us.

## Repo layout

```
.claude-plugin/         Claude Code plugin + marketplace manifests
skills/
  gtm-business/         SKILL.md, profiles/
  gtm-outreach/         SKILL.md, references/
  gtm-wildcards/        SKILL.md, tactics/
  gtm-campaign/         SKILL.md, references/
  gtm-capture/          SKILL.md
scripts/install-skills.sh
AGENTS.md               Rules for agents and people editing this repo (CLAUDE.md imports it)
```
