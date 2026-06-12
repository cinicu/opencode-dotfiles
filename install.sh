#!/usr/bin/env bash
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
NC='\033[0m'

info()  { echo -e "\n${CYAN}==>${NC} $1"; }
ok()    { echo -e "  ${GREEN}✓${NC} $1"; }
err()   { echo -e "  ${RED}✗${NC} $1"; }

INSTALL_DIR="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SKILLS=(
    7zip academic-writing caveman critical-analysis ethics-review
    hypothesis-testing lateral-thinking literature-review memory-logger
    polish qualitative-research quantitative-analysis research-manager
    research-methodology research-synthesis screenshot skill-creator
    systematic-review using-opencode-researcher
)

echo -e "${CYAN}===== OpenCode Dotfiles Installer =====${NC}"
info "Target: $INSTALL_DIR"

# Skills
mkdir -p "$INSTALL_DIR/skills"
count=0
for s in "${SKILLS[@]}"; do
    src="$SCRIPT_DIR/skills/$s/SKILL.md"
    dst="$INSTALL_DIR/skills/$s"
    if [ -f "$src" ]; then
        mkdir -p "$dst"
        cp -r "$SCRIPT_DIR/skills/$s/"* "$dst/" 2>/dev/null || true
        count=$((count + 1))
    fi
done
ok "$count skills installed"

# Agents
info "Installing agents..."
mkdir -p "$INSTALL_DIR/agents"
cp -r "$SCRIPT_DIR/agents/"* "$INSTALL_DIR/agents/" 2>/dev/null || true
ok "Agents installed"

# Config docs
info "Installing config docs..."
cp "$SCRIPT_DIR/AGENTS.md" "$INSTALL_DIR/AGENTS.md" 2>/dev/null || true
cp "$SCRIPT_DIR/SKILLS.md" "$INSTALL_DIR/SKILLS.md" 2>/dev/null || true
ok "Config docs installed"

# Scripts
info "Installing scripts..."
mkdir -p "$INSTALL_DIR/scripts"
cp -r "$SCRIPT_DIR/scripts/"* "$INSTALL_DIR/scripts/" 2>/dev/null || true
ok "Scripts installed"

# opencode.jsonc from template
info "Configuring MCP servers..."
tmpl="$SCRIPT_DIR/opencode.jsonc.template"
cfg="$INSTALL_DIR/opencode.jsonc"
if [ ! -f "$cfg" ] && [ -f "$tmpl" ]; then
    cp "$tmpl" "$cfg"
    ok "Created opencode.jsonc from template"
    echo -e "  ${CYAN}Edit $cfg to set your API keys and MCP paths${NC}"
else
    ok "opencode.jsonc already exists (skipping)"
fi

# Healthcheck
info "Healthcheck"
if command -v opencode &>/dev/null; then
    ok "opencode CLI found"
else
    err "opencode CLI not in PATH"
fi

echo -e "\n${GREEN}===== Install complete =====${NC}"
echo "Next steps:"
echo "  1. Edit $cfg with your API keys and MCP paths"
echo "  2. Ensure MCP servers are installed (see .env.example)"
echo "  3. Run: opencode"
