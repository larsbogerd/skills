# skills

My personal agent skills for Claude Code and other coding agents.

## Skills

| Skill | What it does |
|---|---|
| [`sync-agent-skills`](skills/sync-agent-skills/SKILL.md) | Links skills from `~/.agents/skills/` into `~/.claude/skills/`, so that skills you add by hand, or install for other agents only, show up in Claude Code. Removes links to skills that are gone. |

## Install

### With skills.sh

Requires [Node.js](https://nodejs.org).

```sh
npx skills add larsbogerd/skills -g
```

Select the skills you want and the agents to install them for. To update: `npx skills update -g`.

### As a Claude Code plugin

```sh
claude plugin install larsbogerd-skills --marketplace larsbogerd/skills
```

This installs all the skills. To update: `claude plugin update larsbogerd-skills@larsbogerd`.

Use one of the two ways, not both. With both, Claude Code shows each skill twice.

## Develop

```sh
git clone https://github.com/larsbogerd/skills.git
sh skills/scripts/link-skills.sh
```

`link-skills.sh` links each skill in this repo into `~/.agents/skills/` and then into `~/.claude/skills/`. Edits work right away. Run it again after you add, remove or rename a skill.

## Layout

```text
skills/<name>/
├── SKILL.md       instructions, and when to use the skill
├── references/    files the skill reads when it needs them
└── scripts/       scripts the skill runs
```

Rules for agents that change this repo are in [AGENTS.md](AGENTS.md).
