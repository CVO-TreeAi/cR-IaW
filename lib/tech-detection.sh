#!/bin/bash

# Tech detection helper functions for IaW Agent
# Automatically detects project type based on files and structure

# Function to detect if current directory is a tech project
detect_tech_project() {
    local project_type="writing"
    
    # Check for iOS/Swift indicators
    if [ -f "Package.swift" ] || [ -d "*.xcodeproj" ] || [ -d "*.xcworkspace" ] || [ -f "Info.plist" ]; then
        project_type="swift-ios"
    # Check for Next.js indicators
    elif [ -f "next.config.js" ] || [ -f "next.config.ts" ] || [ -f "package.json" ]; then
        if [ -f "package.json" ] && grep -q "next" package.json 2>/dev/null; then
            project_type="nextjs-vercel"
        fi
    # Check for general tech project indicators
    elif [ -d "src" ] || [ -d "lib" ] || [ -f "README.md" ] && grep -qE "(API|SDK|framework|library)" README.md 2>/dev/null; then
        project_type="tech-general"
    fi
    
    # Check if .iaw-config.json already specifies type
    if [ -f ".iaw-config.json" ]; then
        local config_type=$(grep -o '"project_type"[[:space:]]*:[[:space:]]*"[^"]*"' .iaw-config.json | cut -d'"' -f4)
        if [ -n "$config_type" ]; then
            project_type="$config_type"
        fi
    fi
    
    echo "$project_type"
}

# Function to get appropriate tech stack context
get_tech_stack_context() {
    local project_type="$1"
    local tech_stack_file=""
    
    case "$project_type" in
        "swift-ios")
            tech_stack_file="$HOME/claude-iaw-agent/templates/tech-stacks/swift-ios-stack.md"
            ;;
        "nextjs-vercel")
            tech_stack_file="$HOME/claude-iaw-agent/templates/tech-stacks/nextjs-vercel-stack.md"
            ;;
        "tech-general"|"custom")
            # Return empty for custom tech stacks
            tech_stack_file=""
            ;;
        *)
            # Writing project, no tech stack
            tech_stack_file=""
            ;;
    esac
    
    echo "$tech_stack_file"
}

# Function to create tech-specific directories
create_tech_directories() {
    local project_type="$1"
    
    # Create base directories for all projects
    mkdir -p content/{drafts,published,archive}
    mkdir -p research/{sources,notes}
    mkdir -p planning/{outlines,brainstorms}
    mkdir -p context/session-logs
    
    # Add tech-specific directories
    if [[ "$project_type" == "swift-ios" ]] || [[ "$project_type" == "nextjs-vercel" ]] || [[ "$project_type" == "tech-general" ]]; then
        mkdir -p architecture/{decisions,diagrams,patterns}
        mkdir -p specs/{features,requirements,user-stories}
        mkdir -p api-docs/{endpoints,schemas,examples}
        mkdir -p testing/{plans,scenarios,qa-notes}
        mkdir -p tech-stack
        
        # iOS specific
        if [[ "$project_type" == "swift-ios" ]]; then
            mkdir -p architecture/ios-patterns
            mkdir -p specs/ui-specs
            mkdir -p testing/testflight-notes
        fi
        
        # Next.js specific
        if [[ "$project_type" == "nextjs-vercel" ]]; then
            mkdir -p architecture/components
            mkdir -p api-docs/server-actions
            mkdir -p deployment/{vercel-config,environment-vars}
        fi
    fi
}

# Function to generate tech-aware claude.md
generate_tech_claude_md() {
    local project_type="$1"
    local project_name="$2"
    local tech_stack_file="$3"
    
    if [[ "$project_type" == "writing" ]]; then
        # Use standard writing template
        cp "$HOME/claude-iaw-agent/templates/claude-md-root.md" claude.md
    else
        # Create tech-enhanced claude.md
        cat > claude.md << 'EOF'
# CLAUDE.md - Technical Documentation Project

## Project Overview
Technical planning and documentation project for developing software solutions.

## Project Type
EOF
        echo "Type: $project_type" >> claude.md
        
        if [ -f "$tech_stack_file" ]; then
            echo "" >> claude.md
            echo "## Technology Stack" >> claude.md
            echo "" >> claude.md
            cat "$tech_stack_file" >> claude.md
        fi
        
        cat >> claude.md << 'EOF'

## Documentation Structure

### Technical Directories
- `architecture/` - System design and architectural decisions
- `specs/` - Feature specifications and requirements
- `api-docs/` - API documentation and schemas
- `testing/` - Test plans and QA documentation
- `tech-stack/` - Technology stack references

### Writing Directories
- `content/` - Documentation drafts and articles
- `research/` - Technical research and references
- `planning/` - Project planning and roadmaps
- `context/` - Session logs and meta information

## Development Guidelines

### Documentation Standards
- Keep code snippets under 400 lines
- Focus on planning and design, not implementation
- Include diagrams and visual representations
- Document decisions and rationale
- Maintain clear API specifications

### ADHD/Autism Support
- Break complex systems into manageable chunks
- Use visual diagrams for architecture
- Maintain clear navigation structure
- Preserve all context and decisions
- Allow non-linear exploration of concepts

## Important Notes
- This is a PLANNING repository, not implementation
- Focus on architecture, design, and specifications
- Code examples are for illustration only
- Maintain comprehensive documentation
- Regular commits to preserve thinking process

EOF
    fi
}

# Function to update .iaw-config.json with tech stack
update_config_with_tech() {
    local project_type="$1"
    local config_file=".iaw-config.json"
    
    if [ -f "$config_file" ]; then
        # Update existing config
        # This is a simplified version - in production you'd use jq or similar
        sed -i.bak '/"project":/a\    "project_type": "'"$project_type"'",' "$config_file"
        rm "${config_file}.bak"
    fi
}