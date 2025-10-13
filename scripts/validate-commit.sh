#!/bin/bash

# Commit message validation script for local development
# Usage: ./scripts/validate-commit.sh "commit message"
# Validates conventional commit format and provides feedback

set -e

COMMIT_MSG="$1"

if [ -z "$COMMIT_MSG" ]; then
    echo "Usage: $0 \"commit message\""
    exit 1
fi

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Validating commit message:${NC} $COMMIT_MSG"

# Check conventional commit format
CONVENTIONAL_PATTERN="^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\(.+\))?: .{1,50}"

if [[ ! $COMMIT_MSG =~ $CONVENTIONAL_PATTERN ]]; then
    echo -e "${RED}❌ Invalid commit message format${NC}"
    echo ""
    echo "Commit message should follow Conventional Commits format:"
    echo "  <type>[optional scope]: <description>"
    echo ""
    echo "Valid types: feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert"
    echo ""
    echo "Examples:"
    echo "  feat: add new buffer management system"
    echo "  fix(core): resolve memory leak in command processor"
    echo "  docs: update installation instructions"
    echo "  refactor(config): simplify configuration parsing"
    echo ""
    exit 1
fi

# Check for breaking changes
if [[ $COMMIT_MSG =~ "!" ]] || [[ $COMMIT_MSG =~ "BREAKING CHANGE" ]]; then
    echo -e "${YELLOW}⚠️  Breaking change detected${NC}"
fi

# Check message length
MSG_LENGTH=${#COMMIT_MSG}
if [ $MSG_LENGTH -gt 72 ]; then
    echo -e "${YELLOW}⚠️  Commit message is longer than 72 characters ($MSG_LENGTH)${NC}"
fi

# Check for imperative mood (basic check)
DESCRIPTION=$(echo "$COMMIT_MSG" | sed -E 's/^[a-z]+(\(.+\))?: //')
FIRST_WORD=$(echo "$DESCRIPTION" | awk '{print $1}')

# Common non-imperative words
NON_IMPERATIVE=("added" "fixed" "updated" "changed" "removed" "deleted" "created" "modified")

for word in "${NON_IMPERATIVE[@]}"; do
    if [[ "$(echo "$FIRST_WORD" | tr '[:upper:]' '[:lower:]')" == "$word" ]]; then
        echo -e "${YELLOW}⚠️  Consider using imperative mood: '$FIRST_WORD' -> '${FIRST_WORD%ed}'${NC}"
        break
    fi
done

echo -e "${GREEN}✅ Commit message is valid${NC}"

# Show commit message breakdown
TYPE=$(echo "$COMMIT_MSG" | sed -E 's/^([a-z]+)(\(.+\))?: .*/\1/')
SCOPE=$(echo "$COMMIT_MSG" | sed -E 's/^[a-z]+\((.+)\): .*/\1/')
if [[ $SCOPE == $COMMIT_MSG ]]; then
    SCOPE=""
fi

echo ""
echo -e "${GREEN}Commit breakdown:${NC}"
echo "  Type: $TYPE"
if [ -n "$SCOPE" ]; then
    echo "  Scope: $SCOPE"
fi
echo "  Description: $DESCRIPTION"
echo "  Length: $MSG_LENGTH characters"
