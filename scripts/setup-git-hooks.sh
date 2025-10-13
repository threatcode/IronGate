#!/bin/bash

# Setup git hooks for commit message validation
# Run this script to install local git hooks

set -e

REPO_ROOT=$(git rev-parse --show-toplevel)
HOOKS_DIR="$REPO_ROOT/.git/hooks"

echo "Setting up git hooks for IronGate..."

# Create commit-msg hook
cat > "$HOOKS_DIR/commit-msg" << 'EOF'
#!/bin/bash

# Git commit-msg hook for conventional commits validation
# This hook validates commit messages against conventional commits format

COMMIT_MSG_FILE="$1"
COMMIT_MSG=$(cat "$COMMIT_MSG_FILE")

# Skip validation for merge commits
if [[ $COMMIT_MSG =~ ^Merge ]]; then
    exit 0
fi

# Skip validation for revert commits (they have their own format)
if [[ $COMMIT_MSG =~ ^Revert ]]; then
    exit 0
fi

# Run validation script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(git rev-parse --show-toplevel)"

if [ -f "$REPO_ROOT/scripts/validate-commit.sh" ]; then
    "$REPO_ROOT/scripts/validate-commit.sh" "$COMMIT_MSG"
else
    echo "Warning: Commit validation script not found"
    exit 0
fi
EOF

# Make hook executable
chmod +x "$HOOKS_DIR/commit-msg"

# Create prepare-commit-msg hook for commit template
cat > "$HOOKS_DIR/prepare-commit-msg" << 'EOF'
#!/bin/bash

# Git prepare-commit-msg hook
# Provides a template for conventional commits

COMMIT_MSG_FILE="$1"
COMMIT_SOURCE="$2"

# Only add template for regular commits (not merge, squash, etc.)
if [ -z "$COMMIT_SOURCE" ]; then
    cat > "$COMMIT_MSG_FILE" << 'TEMPLATE'
# <type>[optional scope]: <description>
#
# [optional body]
#
# [optional footer(s)]
#
# Types:
#   feat:     A new feature
#   fix:      A bug fix
#   docs:     Documentation only changes
#   style:    Changes that do not affect the meaning of the code
#   refactor: A code change that neither fixes a bug nor adds a feature
#   perf:     A code change that improves performance
#   test:     Adding missing tests or correcting existing tests
#   build:    Changes that affect the build system or external dependencies
#   ci:       Changes to CI configuration files and scripts
#   chore:    Other changes that don't modify src or test files
#   revert:   Reverts a previous commit
#
# Scopes (optional):
#   core, buffer, config, addons, commander, mime, protocol, deps
#
# Examples:
#   feat: add new buffer management system
#   fix(core): resolve memory leak in command processor
#   docs: update installation instructions
#   feat!: remove deprecated API (breaking change)
#
# Breaking changes:
#   Add ! after type/scope or include "BREAKING CHANGE:" in footer
TEMPLATE
fi
EOF

chmod +x "$HOOKS_DIR/prepare-commit-msg"

echo "✅ Git hooks installed successfully!"
echo ""
echo "Installed hooks:"
echo "  - commit-msg: Validates commit messages against conventional commits"
echo "  - prepare-commit-msg: Provides commit message template"
echo ""
echo "To test the commit validation:"
echo "  ./scripts/validate-commit.sh \"feat: add new feature\""
