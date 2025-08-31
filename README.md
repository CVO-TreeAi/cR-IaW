# Claude Code IaW Agent - Iterative Agentic Writing

Transform messy thoughts into organized documents through iterative improvement.

## Quick Start

```bash
# Install the agent
./install.sh

# Start a new writing project
cR IaW init

# Begin writing session
cR IaW
```

## Features

- **Iterative Writing**: Transform rough drafts through structured passes
- **ADHD/Autism Support**: Non-linear capture, visual organization, context preservation
- **Git Integration**: Automatic version control with meaningful commits
- **Context Management**: claude.md files maintain project coherence
- **GitHub Sync**: Push/pull to collaborate and backup

## Commands

- `cR IaW` - Start iterative writing session
- `cR IaW init` - Initialize new writing project
- `cR IaW connect` - Connect to existing GitHub repo
- `cR IaW brainstorm` - ADHD-friendly brainstorming mode
- `cR IaW organize` - Organize existing content
- `cR IaW status` - Show project status

## Project Structure

```
writing-project/
├── claude.md           # Master context file
├── .iaw-config.json   # Project configuration
├── content/
│   ├── drafts/        # Work in progress
│   ├── published/     # Finalized content
│   └── archive/       # Historical versions
├── research/
│   ├── sources/       # External references
│   └── notes/         # Research notes
└── planning/
    ├── outlines/      # Document outlines
    └── brainstorms/   # Idea exploration
```

## How It Works

1. **Initialize**: Create GitHub repo and project structure
2. **Write**: Start with messy notes, thoughts, fragments
3. **Iterate**: Agent organizes and refines through passes
4. **Version**: Auto-commits preserve all iterations
5. **Context**: claude.md files maintain continuity

## ADHD/Autism Features

- Accept ideas in any order
- Visual organization with diagrams
- Never lose previous thoughts  
- Chunked interactions
- Flexible pacing
- Clear progress tracking

## Requirements

- macOS (optimized for Warp terminal)
- Claude Code CLI installed
- Git configured
- GitHub account (for sync)

## Notes

- Writing repos only - no code files over 400 lines
- Focus on brainstorming, planning, documentation
- Use resulting repos as knowledge source for coding