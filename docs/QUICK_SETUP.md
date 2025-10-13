# Quick Setup Reference

## 🔗 Direct Links (Replace `[username]` with your GitHub username)

### Repository Secrets
- **Secrets Page**: `https://github.com/[username]/IronGate/settings/secrets/actions`

### Branch Protection
- **Branch Settings**: `https://github.com/[username]/IronGate/settings/branches`

### External Services
- **crates.io API Tokens**: `https://crates.io/me`
- **Codecov Repository**: `https://codecov.io/gh/[username]/IronGate`

## ⚡ Quick Commands

### Generate Test Release
```bash
# Create and push a test tag
git tag v0.1.0-test
git push origin v0.1.0-test

# Watch the release workflow
# Go to: https://github.com/[username]/IronGate/actions
```

### Test CI Pipeline
```bash
# Create test branch
git checkout -b test-ci-setup

# Make a small change
echo "# CI Test" >> test-ci.md
git add test-ci.md
git commit -m "test: verify CI pipeline setup"
git push origin test-ci-setup

# Create PR and watch CI run
```

### Verify Branch Protection
```bash
# This should fail (good!)
git checkout main
git commit --allow-empty -m "test: direct push should fail"
git push origin main
```

## 📋 Setup Checklist

- [ ] **CARGO_REGISTRY_TOKEN** added to repository secrets
- [ ] **CODECOV_TOKEN** added to repository secrets  
- [ ] **Branch protection** enabled for `main` branch
- [ ] **Required status checks** configured
- [ ] **GitHub Actions** permissions set to read/write
- [ ] **Dependabot** alerts enabled
- [ ] **Test CI pipeline** with a PR
- [ ] **Test release process** with a tag
- [ ] **Verify branch protection** blocks direct pushes

## 🎯 Success Indicators

✅ **CI Pipeline Working**: All checks pass on test PR  
✅ **Branch Protection Active**: Direct pushes to main are blocked  
✅ **Release Automation**: Test tag triggers binary builds  
✅ **Coverage Reporting**: Codecov shows coverage data  
✅ **Security Scanning**: No vulnerabilities detected  

## 🚨 Common Issues

| Issue | Solution |
|-------|----------|
| CI fails with "secrets not found" | Check secret names match exactly |
| Branch protection not working | Ensure you're not an admin bypass |
| Release workflow fails | Verify CARGO_REGISTRY_TOKEN is valid |
| Coverage upload fails | Check CODECOV_TOKEN and repository setup |

## 📞 Need Help?

1. Check the detailed [Setup Guide](./SETUP_GUIDE.md)
2. Review [CI/CD Documentation](./CICD.md)
3. Check GitHub Actions logs in the "Actions" tab
