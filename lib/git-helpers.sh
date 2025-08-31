#!/bin/bash

# Git helper functions for IaW Agent
# Handles version control operations for writing projects

# Function to initialize git repo with IaW structure
init_git_repo() {
    local repo_name="$1"
    
    git init
    
    # Create .gitignore for writing projects
    cat > .gitignore << 'EOF'
# IaW Agent Files
.iaw-session
*.tmp
*.swp
*.swo
*~
.DS_Store

# Session logs (optional - remove if you want to track)
context/session-logs/active-*

# Large binary files
*.pdf
*.zip
*.tar.gz

# Personal notes (optional)
personal/
private/
EOF

    git add .gitignore
    git commit -m "Initial commit: IaW writing project setup"
}

# Function to create smart commits
smart_commit() {
    local message="$1"
    local timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    
    git add -A
    git commit -m "[$timestamp] $message

Automated commit by IaW Agent
Context preserved in claude.md files"
}

# Function to create and switch to a new branch
create_branch() {
    local branch_type="$1"
    local branch_name="$2"
    local timestamp=$(date +"%Y%m%d-%H%M%S")
    
    case "$branch_type" in
        "draft")
            git checkout -b "draft-${branch_name}-${timestamp}"
            ;;
        "brainstorm")
            git checkout -b "brainstorm-${branch_name}-${timestamp}"
            ;;
        *)
            git checkout -b "${branch_name}"
            ;;
    esac
}

# Function to sync with GitHub
sync_github() {
    if git remote | grep -q origin; then
        echo "Pulling latest changes..."
        git pull origin main --rebase
        
        echo "Pushing local changes..."
        git push origin $(git branch --show-current)
    else
        echo "No remote origin configured. Run 'cR IaW connect' to set up GitHub."
    fi
}

# Function to archive old drafts
archive_drafts() {
    local archive_dir="content/archive/$(date +%Y-%m)"
    mkdir -p "$archive_dir"
    
    find content/drafts -type f -mtime +30 -exec mv {} "$archive_dir" \;
    
    if [ -n "$(ls -A $archive_dir)" ]; then
        smart_commit "Archived old drafts to $archive_dir"
    fi
}

# Function to create a snapshot of current work
create_snapshot() {
    local snapshot_name="$1"
    local timestamp=$(date +"%Y%m%d-%H%M%S")
    
    git stash
    git tag "snapshot-${snapshot_name}-${timestamp}"
    git stash pop
    
    echo "Created snapshot: snapshot-${snapshot_name}-${timestamp}"
}