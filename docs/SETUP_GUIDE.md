# Repository Setup Guide

This guide walks you through configuring your GitHub repository for the CI/CD pipeline.

## 🔐 Repository Secrets Configuration

### 1. CARGO_REGISTRY_TOKEN (Required for Publishing to crates.io)

**Step 1: Generate Token on crates.io**
1. Go to [crates.io](https://crates.io/)
2. Sign in with your GitHub account
3. Click on your profile (top right) → "Account Settings"
4. Go to "API Tokens" tab
5. Click "New Token"
6. Enter a token name (e.g., "IronGate CI/CD")
7. Select scopes:
   - ✅ `publish-new` (to publish new crates)
   - ✅ `publish-update` (to publish updates)
8. Click "Create token"
9. **IMPORTANT**: Copy the token immediately (it won't be shown again)

**Step 2: Add Token to GitHub Repository**
1. Go to your GitHub repository: `https://github.com/[username]/IronGate`
2. Click "Settings" tab
3. In the left sidebar, click "Secrets and variables" → "Actions"
4. Click "New repository secret"
5. Name: `CARGO_REGISTRY_TOKEN`
6. Secret: Paste the token from crates.io
7. Click "Add secret"

### 2. CODECOV_TOKEN (Required for Coverage Reporting)

**Step 1: Set up Codecov Account**
1. Go to [codecov.io](https://codecov.io/)
2. Sign in with your GitHub account
3. Click "Add repository"
4. Find and select your `IronGate` repository
5. Click on the repository to view its settings
6. Copy the "Repository Upload Token" (found in Settings → General)

**Step 2: Add Token to GitHub Repository**
1. Go to your GitHub repository settings
2. Navigate to "Secrets and variables" → "Actions"
3. Click "New repository secret"
4. Name: `CODECOV_TOKEN`
5. Secret: Paste the upload token from Codecov
6. Click "Add secret"

## 🛡️ Branch Protection Configuration

### Set Up Branch Protection for Main Branch

1. Go to your GitHub repository
2. Click "Settings" tab
3. In the left sidebar, click "Branches"
4. Click "Add rule" (or "Add branch protection rule")
5. Configure the following settings:

**Branch name pattern:**
```
main
```

**Protection Rules:**
- ✅ **Require a pull request before merging**
  - ✅ Require approvals: `1`
  - ✅ Dismiss stale PR approvals when new commits are pushed
  - ✅ Require review from code owners (if you have CODEOWNERS file)

- ✅ **Require status checks to pass before merging**
  - ✅ Require branches to be up to date before merging
  - **Required status checks** (add these as they become available):
    - `Test Suite (ubuntu-latest, stable)`
    - `Test Suite (windows-latest, stable)`
    - `Test Suite (macos-latest, stable)`
    - `Security Audit`
    - `Code Coverage`
    - `MSRV Check`

- ✅ **Require conversation resolution before merging**

- ✅ **Restrict pushes that create files that have a path length longer than this limit**
  - Limit: `250`

- ✅ **Do not allow bypassing the above settings**
  - ✅ Include administrators

6. Click "Create" to save the branch protection rule

## 📋 Additional Configuration Steps

### 1. Enable GitHub Actions (if not already enabled)
1. Go to repository "Settings"
2. Click "Actions" → "General"
3. Under "Actions permissions":
   - Select "Allow all actions and reusable workflows"
4. Under "Workflow permissions":
   - Select "Read and write permissions"
   - ✅ Allow GitHub Actions to create and approve pull requests

### 2. Configure Dependabot Alerts
1. Go to repository "Settings"
2. Click "Security & analysis"
3. Enable:
   - ✅ Dependency graph
   - ✅ Dependabot alerts
   - ✅ Dependabot security updates

### 3. Set Up Issue Templates (Optional)
Create `.github/ISSUE_TEMPLATE/` directory with templates for:
- Bug reports
- Feature requests
- Security vulnerabilities

### 4. Create CODEOWNERS File (Optional)
Create `.github/CODEOWNERS` file to automatically request reviews:
```
# Global owners
* @yourusername

# Rust code
*.rs @yourusername
Cargo.toml @yourusername
Cargo.lock @yourusername

# CI/CD
.github/ @yourusername
Dockerfile @yourusername
```

## ✅ Verification Steps

### 1. Test the CI Pipeline
1. Create a new branch:
   ```bash
   git checkout -b test-ci
   ```
2. Make a small change (e.g., add a comment to a file)
3. Commit and push:
   ```bash
   git add .
   git commit -m "test: verify CI pipeline"
   git push origin test-ci
   ```
4. Create a pull request
5. Verify that all CI checks run successfully

### 2. Test Branch Protection
1. Try to push directly to main (should be blocked):
   ```bash
   git checkout main
   git commit --allow-empty -m "test: direct push"
   git push origin main
   ```
2. This should fail with a branch protection error

### 3. Test Release Process
1. Create and push a test tag:
   ```bash
   git tag v0.1.0-test
   git push origin v0.1.0-test
   ```
2. Check that the release workflow runs
3. Verify binaries are built and attached to the release
4. Delete the test release and tag when done

## 🚨 Security Best Practices

1. **Never commit secrets** to your repository
2. **Regularly rotate tokens** (every 6-12 months)
3. **Use least privilege** principle for tokens
4. **Monitor secret usage** in GitHub Actions logs
5. **Enable 2FA** on all accounts (GitHub, crates.io, Codecov)

## 📞 Getting Help

If you encounter issues:

1. **GitHub Actions logs**: Check the "Actions" tab for detailed error messages
2. **GitHub Docs**: [Branch protection rules](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/defining-the-mergeability-of-pull-requests/about-protected-branches)
3. **Codecov Support**: [Codecov documentation](https://docs.codecov.com/)
4. **Crates.io Help**: [Publishing guide](https://doc.rust-lang.org/cargo/reference/publishing.html)

## 🎯 Next Steps After Setup

1. **Create your first release**: Tag version `v0.1.0`
2. **Monitor CI/CD**: Watch the first few runs carefully
3. **Review coverage reports**: Aim for >80% code coverage
4. **Set up notifications**: Configure GitHub notifications for CI failures
5. **Document release process**: Update team on new workflow
