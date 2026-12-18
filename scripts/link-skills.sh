#!/bin/sh
# Link every skill in this repo into ~/.agents/skills, then run sync.sh so
# that Claude Code gets a link too. The links point into this repo, so an
# edit or a `git pull` reaches every agent with no reinstall.
# Run it again after you add, remove or rename a skill.
repo=$(cd "$(dirname "$0")/.." && pwd -P)
dst="${SKILLS_SRC:-$HOME/.agents/skills}"
mkdir -p "$dst"

for skill_md in "$repo"/skills/*/SKILL.md; do
  [ -f "$skill_md" ] || continue
  src=$(dirname "$skill_md")
  name=$(basename "$src")
  link="$dst/$name"

  if [ -L "$link" ]; then
    [ "$(readlink "$link")" = "$src" ] && { echo "ok      $name"; continue; }
    ln -sfn "$src" "$link" && echo "relink  $name"
  elif [ -e "$link" ]; then
    # Probably installed with `npx skills`. Remove it first to use this repo:
    #   npx skills remove <name> -g
    echo "skip    $name (a real folder with this name exists in $dst)"
  else
    ln -s "$src" "$link" && echo "linked  $name"
  fi
done

# Remove links into this repo whose skill is gone.
for l in "$dst"/*; do
  [ -L "$l" ] || continue
  case "$(readlink "$l")" in
    "$repo"/skills/*) [ -e "$l" ] || { rm "$l" && echo "removed $(basename "$l") (no longer in $repo/skills)"; } ;;
  esac
done

echo "--- Claude Code"
SKILLS_SRC="$dst" sh "$repo/skills/sync-agent-skills/scripts/sync.sh"
