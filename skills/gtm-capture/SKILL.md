---
name: gtm-capture
description: Save new go-to-market knowledge into the team's gtm-strategy playbook, so nobody has to explain it twice. That includes a new wild-card play, a message that worked or flopped, a lesson about a channel, a campaign result, or a new or updated business profile. Use when someone says "remember this", "add this to the playbook", "we tried X and it worked", "log this result", "new tactic", or "set up a profile for <business>". Also use when they want to be interviewed so their GTM knowledge gets written down.
---

# Capture GTM knowledge

The playbook only gets better if what we learn is written down in the right place and the right format.

## Where things go

Paths are relative to the root of the gtm-strategy repo.

| What was learned | Where it goes | Format |
|---|---|---|
| A new unconventional play | `skills/gtm-wildcards/tactics/<slug>.md`, plus a row in the index table in `skills/gtm-wildcards/SKILL.md` | Copy `skills/gtm-wildcards/tactics/_template.md` |
| A result from running a play | The play card's `## Results` section **and** the business profile's `## What we've tried` | One line: `YYYY-MM-DD — business — target (company type, role) — what happened — lesson` |
| A message that worked or flopped | `skills/gtm-outreach/references/examples.md` | The entry format at the top of that file |
| A rule or lesson about writing messages | `skills/gtm-outreach/references/principles.md`, or `channels.md` if it's about one channel | Merge into the right section; don't tack on a duplicate |
| A lesson about sequencing or campaigns | `skills/gtm-campaign/references/sequencing.md` | Same: merge it in |
| A new business | `skills/gtm-business/profiles/<slug>.md`, plus a row in the table in `skills/gtm-business/SKILL.md` | Copy `skills/gtm-business/profiles/_template.md` |
| A change to a business (new proof, pricing, ICP) | That business's profile | Edit in place and update `last_updated` |

## Steps

1. **Find the repo.** Edits have to go into a working copy (a git clone) of the gtm-strategy repo. Don't edit the installed plugin copy: it gets overwritten on update. If the current directory isn't the repo (look for `.claude-plugin/plugin.json` with `"name": "gtm-strategy"`), ask where their clone is. If they don't have one, write the entry in the chat and say exactly which file it belongs in.
2. **Pin down the facts.** What happened, for which business, to whom (company type and role is enough), when, and the result. Ask for anything missing, all in one message. Don't pad a thin note with made-up detail. Mark unknowns as unknown.
3. **Write it** in the format for that destination. Keep the user's own words where they're sharper than a rewrite would be. Before adding, look for an existing entry on the same thing and update that instead.
4. **Update any index table** you touched: plays in `skills/gtm-wildcards/SKILL.md`, businesses in `skills/gtm-business/SKILL.md`.
5. **Show the diff**, then offer to commit, and to push or open a pull request if that's how the team works. Don't commit without a yes. Once it's merged, teammates get it the next time their plugin updates.

## Privacy

Company names, roles, what we tried and what happened are fine to store. Don't store prospects' personal emails, phone numbers or home addresses, or anything someone told us in confidence. Never store API keys or passwords.

## Interview mode

Use this when someone has a lot to get down ("interview me", "let me brain-dump", "pull what I know out of my head"):

- Do one area at a time: plays they've run, how they write messages, one business profile.
- Ask one or two concrete questions at a time. For example:
  - "What's the best first message you've ever sent? Paste it if you have it, and tell me what happened."
  - "Tell me about a time a gift or a physical touch got you a meeting. What was it, who was it for, and why do you think it worked?"
  - "What's something everyone does in outreach that you think is wrong?"
  - "For {business}: who's the best customer you have, and how did they find you?"
- After each answer, write it into the right file and show what you wrote. Keep going until they stop.
- At the end, list what was added and where.
