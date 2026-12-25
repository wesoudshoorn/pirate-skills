#!/bin/bash
set -e

SKILLS_ROOT="$HOME/.claude/skills"
SKILL_DIR="$SKILLS_ROOT/piratepage"
GALLERY_DIR="$SKILLS_ROOT/piratepage-gallery"
REPO_URL="https://github.com/wesoudshoorn/pirate-skills"

# Determine source: when run as a file from a repo checkout, install that
# checkout. Under `curl | bash` (BASH_SOURCE is empty), or when run from the
# install target itself (e.g. a git-clone install), download from GitHub.
USE_LOCAL=false
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
  if [ -f "$SCRIPT_DIR/SKILL.md" ] && [ -f "$SCRIPT_DIR/GALLERY.md" ] &&
     [ "$SCRIPT_DIR" != "$(cd "$SKILL_DIR" 2>/dev/null && pwd -P)" ]; then
    USE_LOCAL=true
  fi
fi

# Check if already installed
if [ -d "$SKILL_DIR" ]; then
  echo "PiratePage skill is already installed at $SKILL_DIR"
  echo ""
  # Under `curl | bash`, stdin is the script itself, so read the answer from
  # the terminal. With no terminal at all (CI, scripts), re-running the
  # installer means "update".
  if [ -t 0 ]; then
    read -r -p "Update it now? [y/N] " confirm
  elif { : </dev/tty; } 2>/dev/null; then
    read -r -p "Update it now? [y/N] " confirm </dev/tty
  else
    confirm=y
  fi
  if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "Nothing changed."
    exit 0
  fi
  echo "Updating..."
  echo ""
fi

if [ "$USE_LOCAL" = true ]; then
  SRC="$SCRIPT_DIR"
  echo "Installing from local source: $SRC"
else
  echo "Downloading from $REPO_URL ..."
  if ! command -v git &>/dev/null; then
    echo "Error: git is required but not found. Install git and try again."
    exit 1
  fi
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  git clone --depth 1 --quiet "$REPO_URL" "$TMP_DIR/skill"
  SRC="$TMP_DIR/skill"
fi

# Every file the skill reads at runtime. Fail loudly if one is missing rather
# than installing a half-working skill.
FILES="SKILL.md GALLERY.md build-gallery.sh piratepage-picker.js VERSION CHANGELOG.md"
for f in $FILES references/visual-upgrade.md; do
  if [ ! -f "$SRC/$f" ]; then
    echo "Error: $f not found in $SRC. The repo structure may have changed."
    exit 1
  fi
done

mkdir -p "$SKILL_DIR/references" "$GALLERY_DIR"
for f in $FILES; do
  cp "$SRC/$f" "$SKILL_DIR/$f"
done
chmod +x "$SKILL_DIR/build-gallery.sh"
cp "$SRC/references/"*.html "$SRC/references/"*.md "$SKILL_DIR/references/"

# /piratepage-gallery is its own skill: Claude Code only discovers SKILL.md
# files, so register GALLERY.md under its own directory. It finds
# build-gallery.sh via the copy in $SKILL_DIR.
cp "$SRC/GALLERY.md" "$GALLERY_DIR/SKILL.md"

# Verify the install
FILE_COUNT=$(ls "$SKILL_DIR/references/" 2>/dev/null | wc -l | tr -d ' ')

echo "Done. Installed PiratePage $(cat "$SKILL_DIR/VERSION") with $FILE_COUNT reference files to $SKILL_DIR"
echo ""
echo "Usage:"
echo "  /piratepage           Generate a landing page"
echo "  /piratepage-gallery   Browse all section types visually"
echo ""
echo "What's included:"
echo "  SKILL.md              Skill instructions (read automatically by Claude Code)"
echo "  references/           HTML patterns for all section types + visual upgrade system"
echo "  piratepage-picker.js  Variation picker (inline fallback when a CSP blocks the CDN)"
echo "  build-gallery.sh      Builds the section gallery"
echo ""
