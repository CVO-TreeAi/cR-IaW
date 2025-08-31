#!/bin/bash

# IaW Agent Installation Script
# Sets up the Claude Code Iterative Agentic Writing agent

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}Installing Claude Code IaW Agent...${NC}"

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo -e "${YELLOW}Warning: This agent is optimized for macOS with Warp terminal${NC}"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Check for Claude Code installation
if ! command -v claude &> /dev/null; then
    echo -e "${RED}Claude Code is not installed or not in PATH${NC}"
    echo "Please install Claude Code first: https://docs.anthropic.com/en/docs/claude-code"
    exit 1
fi

# Set installation directory
IAW_HOME="$HOME/claude-iaw-agent"
INSTALL_DIR="$HOME/.local/bin"

# Create installation directory if it doesn't exist
mkdir -p "$INSTALL_DIR"

# Create symbolic link for cR command
if [ -f "$IAW_HOME/scripts/cR" ]; then
    ln -sf "$IAW_HOME/scripts/cR" "$INSTALL_DIR/cR"
    chmod +x "$INSTALL_DIR/cR"
    echo -e "${GREEN}✓ Created cR command in $INSTALL_DIR${NC}"
else
    echo -e "${RED}Error: cR script not found at $IAW_HOME/scripts/cR${NC}"
    exit 1
fi

# Add to PATH if not already there
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo ""
    echo -e "${YELLOW}Add the following to your shell configuration:${NC}"
    echo -e "${GREEN}export PATH=\"\$PATH:$INSTALL_DIR\"${NC}"
    echo ""
    
    # Detect shell and provide specific instructions
    if [ -n "$ZSH_VERSION" ]; then
        SHELL_CONFIG="$HOME/.zshrc"
        echo "For Zsh, add to: $SHELL_CONFIG"
    elif [ -n "$BASH_VERSION" ]; then
        SHELL_CONFIG="$HOME/.bashrc"
        echo "For Bash, add to: $SHELL_CONFIG"
    fi
    
    read -p "Add to $SHELL_CONFIG automatically? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "" >> "$SHELL_CONFIG"
        echo "# Claude Code IaW Agent" >> "$SHELL_CONFIG"
        echo "export PATH=\"\$PATH:$INSTALL_DIR\"" >> "$SHELL_CONFIG"
        echo -e "${GREEN}✓ Added to $SHELL_CONFIG${NC}"
        echo -e "${YELLOW}Please restart your terminal or run: source $SHELL_CONFIG${NC}"
    fi
fi

# Create initial configuration directory
mkdir -p "$HOME/.config/claude-iaw"

# Test installation
echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo ""
echo "Available commands:"
echo -e "  ${GREEN}cR IaW${NC} - Start iterative writing session"
echo -e "  ${GREEN}cR IaW init${NC} - Initialize new writing project"
echo -e "  ${GREEN}cR IaW connect${NC} - Connect to existing GitHub repo"
echo -e "  ${GREEN}cR IaW brainstorm${NC} - ADHD/autism-friendly brainstorming"
echo -e "  ${GREEN}cR IaW organize${NC} - Organize existing content"
echo -e "  ${GREEN}cR IaW status${NC} - Show project status"
echo -e "  ${GREEN}cR IaW help${NC} - Show all commands"
echo ""
echo -e "${YELLOW}To get started:${NC}"
echo "1. Navigate to your writing project directory"
echo "2. Run: cR IaW init"
echo "3. Follow the prompts to set up your GitHub repository"
echo ""
echo -e "${GREEN}Happy writing!${NC}"