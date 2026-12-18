# Skills repo

- Each skill is a folder `skills/<name>/` with a `SKILL.md`. The folder name is the same as `name` in the frontmatter. The frontmatter has `name` and `description`.
- Optional subfolders: `references/` for files the skill reads when it needs them, `scripts/` for scripts it runs.
- When you add, rename or remove a skill, update the Skills table in `README.md`. Then run `scripts/link-skills.sh` so the change reaches the local agents.
- The Claude Code plugin finds every skill in `skills/` itself, so do not list skills in `.claude-plugin/plugin.json`. Do not add a `version` either: without one, each commit is a new version for plugin users.
- After you change a file in `.claude-plugin/`, run `claude plugin validate .`. Expect warnings only for the missing `version` and the missing icon.
