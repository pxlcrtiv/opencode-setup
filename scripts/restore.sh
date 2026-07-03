#!/usr/bin/env bash
# restore.sh — One-command restore of opencode configuration
# Usage: bash scripts/restore.sh
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

CONFIG_DIR="$HOME/.config/opencode"
AGENTS_DIR="$HOME/.agents"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   opencode-setup restore script          ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""

# --- Pre-flight checks ---
if [ ! -f "$REPO_DIR/config/AGENTS.md" ]; then
  echo -e "${RED}ERROR: Cannot find config/AGENTS.md. Run this script from the repo root.${NC}"
  echo "  Usage: bash scripts/restore.sh"
  exit 1
fi

# --- Backup existing config ---
if [ -d "$CONFIG_DIR" ]; then
  BACKUP="$CONFIG_DIR.backup.$(date +%Y%m%d-%H%M%S)"
  echo -e "${YELLOW}⚠ Existing config found. Backing up to:${NC}"
  echo "  $BACKUP"
  mkdir -p "$BACKUP"
  cp -r "$CONFIG_DIR/"* "$BACKUP/" 2>/dev/null || true
  echo ""
fi

# --- Restore opencode config ---
echo -e "${GREEN}▶ Restoring opencode config...${NC}"
mkdir -p "$CONFIG_DIR"
cp "$REPO_DIR/config/AGENTS.md" "$CONFIG_DIR/"
cp "$REPO_DIR/config/opencode.jsonc" "$CONFIG_DIR/"

if [ -f "$REPO_DIR/config/package.json" ]; then
  cp "$REPO_DIR/config/package.json" "$CONFIG_DIR/"
fi
if [ -f "$REPO_DIR/config/package-lock.json" ]; then
  cp "$REPO_DIR/config/package-lock.json" "$CONFIG_DIR/"
fi

echo -e "${GREEN}  ✓ Config restored${NC}"

# --- Restore agents ---
echo -e "${GREEN}▶ Restoring agent definitions...${NC}"
mkdir -p "$CONFIG_DIR/agent"
cp "$REPO_DIR/config/agent/"*.md "$CONFIG_DIR/agent/"
echo -e "${GREEN}  ✓ $(ls "$REPO_DIR/config/agent/"*.md | wc -l | tr -d ' ') agents restored${NC}"

# --- Restore commands ---
echo -e "${GREEN}▶ Restoring commands...${NC}"
mkdir -p "$CONFIG_DIR/command"
cp "$REPO_DIR/config/command/"*.md "$CONFIG_DIR/command/"
echo -e "${GREEN}  ✓ Commands restored${NC}"

# --- Restore skills ---
echo -e "${GREEN}▶ Restoring skills...${NC}"
mkdir -p "$AGENTS_DIR/skills"
for skill_dir in "$REPO_DIR/skills"/*/; do
  skill_name=$(basename "$skill_dir")
  mkdir -p "$AGENTS_DIR/skills/$skill_name"
  cp -r "$skill_dir"* "$AGENTS_DIR/skills/$skill_name/"
done
echo -e "${GREEN}  ✓ $(ls -d "$REPO_DIR/skills"/*/ | wc -l | tr -d ' ') skills restored${NC}"

# --- Make skills executable ---
chmod -R +x "$AGENTS_DIR/skills/"*/SKILL.md 2>/dev/null || true

# --- Install npm dependencies ---
if command -v npm &> /dev/null && [ -f "$CONFIG_DIR/package.json" ]; then
  echo -e "${GREEN}▶ Installing npm dependencies...${NC}"
  npm install --prefix "$CONFIG_DIR" 2>&1 | tail -1
  echo -e "${GREEN}  ✓ Dependencies installed${NC}"
fi

echo ""
echo -e "${GREEN}════════════════════════════════════════════${NC}"
echo -e "${GREEN}✓ Restore complete!${NC}"
echo -e "${GREEN}════════════════════════════════════════════${NC}"
echo ""
echo "  Config:  $CONFIG_DIR"
echo "  Agents:  $CONFIG_DIR/agent/"
echo "  Skills:  $AGENTS_DIR/skills/"
echo "  Commands: $CONFIG_DIR/command/"
echo ""
echo "  Restart opencode to apply changes."
