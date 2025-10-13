# Conventional Commits & Automation Guide

This document describes the Conventional Commits standard and automation setup for the IronGate project.

## Overview

IronGate uses [Conventional Commits](https://www.conventionalcommits.org/) to standardize commit messages and enable automated workflows for:

- 🏷️ **Automatic labeling** of pull requests
- 📋 **Semantic versioning** and releases
- 📝 **Changelog generation**
- 🔍 **Commit message validation**

## Commit Message Format

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Types

| Type | Description | Release Impact |
|------|-------------|----------------|
| `feat` | New feature | Minor version bump |
| `fix` | Bug fix | Patch version bump |
| `docs` | Documentation changes | No release |
| `style` | Code style changes (formatting, etc.) | No release |
| `refactor` | Code refactoring | Patch version bump |
| `perf` | Performance improvements | Patch version bump |
| `test` | Adding or updating tests | No release |
| `build` | Build system or dependency changes | No release |
| `ci` | CI/CD pipeline changes | No release |
| `chore` | Maintenance tasks | No release |
| `revert` | Revert previous changes | Patch version bump |

### Scopes

Scopes help identify which component is affected:

- `core` - Core IronGate functionality
- `buffer` - Buffer management component
- `config` - Configuration system
- `addons` - Addon system
- `commander` - Command system
- `mime` - MIME type handling
- `protocol` - Protocol traits and communication
- `deps` - Dependencies

### Examples

```bash
# Feature addition
feat: add new buffer management system
feat(core): implement async command processing

# Bug fixes
fix: resolve memory leak in buffer allocation
fix(config): handle missing configuration files

# Documentation
docs: update installation instructions
docs(api): add examples for buffer operations

# Breaking changes
feat!: remove deprecated buffer API
feat(core)!: change command interface signature

# With body and footer
feat(addons): add plugin hot-reloading

Allows plugins to be reloaded without restarting IronGate.
This improves development experience significantly.

Closes #123
```

## Automated Workflows

### 1. Commit Message Validation

**Trigger**: Pull requests and pushes to main/develop

**What it does**:
- Validates PR titles against conventional commits format
- Checks individual commit messages
- Provides helpful error messages for invalid formats

### 2. Automatic PR Labeling

**Trigger**: Pull request opened/updated

**What it does**:
- Adds type labels based on PR title (`type: feat`, `type: fix`, etc.)
- Adds component labels based on changed files
- Adds size labels based on number of changes
- Adds priority labels based on keywords
- Detects breaking changes and security-related changes

### 3. Semantic Release

**Trigger**: Push to main branch

**What it does**:
- Analyzes commit messages to determine version bump
- Generates changelog from commit messages
- Creates GitHub releases with release notes
- Updates version in Cargo.toml files
- Publishes to crates.io (if configured)

### 4. Label Synchronization

**Trigger**: Push to main branch

**What it does**:
- Syncs repository labels with `.github/labels.yml`
- Ensures consistent labeling across the project

## Local Development Setup

### Install Git Hooks

Run the setup script to install local git hooks:

```bash
./scripts/setup-git-hooks.sh
```

This installs:
- **commit-msg hook**: Validates commit messages locally
- **prepare-commit-msg hook**: Provides commit message template

### Validate Commit Messages

Test your commit messages before committing:

```bash
./scripts/validate-commit.sh "feat: add new feature"
```

### Commit Message Template

When you run `git commit`, you'll see a template with:
- Format explanation
- Available types and scopes
- Examples

## GitHub Labels

The project uses a comprehensive labeling system:

### Type Labels
- `type: feat` - New features
- `type: fix` - Bug fixes
- `type: docs` - Documentation
- `type: refactor` - Code refactoring
- etc.

### Component Labels
- `component: core` - Core functionality
- `component: buffer` - Buffer management
- `component: config` - Configuration
- etc.

### Priority Labels
- `priority: critical` - Critical issues
- `priority: high` - High priority
- `priority: medium` - Medium priority
- `priority: low` - Low priority

### Size Labels
- `size: XS` - 1-10 lines changed
- `size: S` - 11-50 lines changed
- `size: M` - 51-200 lines changed
- `size: L` - 201-500 lines changed
- `size: XL` - 500+ lines changed

### Status Labels
- `status: blocked` - Blocked by dependency
- `status: in-progress` - Currently being worked on
- `status: needs-review` - Ready for review
- `status: ready-to-merge` - Approved and ready

## Breaking Changes

Breaking changes should be indicated in two ways:

1. **Exclamation mark**: Add `!` after type/scope
   ```
   feat!: remove deprecated API
   fix(core)!: change function signature
   ```

2. **Footer**: Include `BREAKING CHANGE:` in commit footer
   ```
   feat: add new authentication system
   
   BREAKING CHANGE: The old auth API has been removed.
   Use the new AuthManager class instead.
   ```

## Release Process

Releases are fully automated:

1. **Commit** using conventional commits format
2. **Merge** to main branch
3. **Semantic release** automatically:
   - Determines version bump
   - Generates changelog
   - Creates GitHub release
   - Updates package versions

### Version Bumping Rules

- **Major** (1.0.0 → 2.0.0): Breaking changes
- **Minor** (1.0.0 → 1.1.0): New features
- **Patch** (1.0.0 → 1.0.1): Bug fixes and other changes

## Configuration Files

- `.github/labels.yml` - Label definitions
- `.commitlintrc.json` - Commit message validation rules
- `.releaserc.json` - Semantic release configuration
- `.github/workflows/conventional-commits.yml` - Validation workflow
- `.github/workflows/pr-labeler.yml` - PR labeling workflow
- `.github/workflows/semantic-release.yml` - Release workflow

## Troubleshooting

### Commit Message Rejected

If your commit message is rejected:

1. Check the format matches: `type[scope]: description`
2. Ensure type is valid (feat, fix, docs, etc.)
3. Keep description under 72 characters
4. Use imperative mood ("add" not "added")

### PR Not Labeled

If your PR isn't getting labeled automatically:

1. Check that the PR title follows conventional commits
2. Ensure the workflow has proper permissions
3. Check workflow logs in GitHub Actions

### Release Not Created

If a release isn't created after merging:

1. Verify commits follow conventional format
2. Check that changes warrant a release (feat/fix/perf/refactor)
3. Review semantic-release workflow logs

## Best Practices

1. **Write clear descriptions**: Be specific about what changed
2. **Use appropriate types**: Choose the most accurate type
3. **Include scope when relevant**: Helps identify affected components
4. **Keep commits atomic**: One logical change per commit
5. **Test locally**: Use validation script before pushing
6. **Review PR labels**: Ensure auto-labeling is correct

## Resources

- [Conventional Commits Specification](https://www.conventionalcommits.org/)
- [Semantic Versioning](https://semver.org/)
- [Keep a Changelog](https://keepachangelog.com/)
- [GitHub Labels Best Practices](https://github.com/yoshuawuyts/github-standard-labels)
