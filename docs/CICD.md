# CI/CD Documentation

This document describes the Continuous Integration and Continuous Deployment (CI/CD) setup for the IronGate project.

## Overview

The CI/CD pipeline is implemented using GitHub Actions and consists of several workflows:

1. **CI Workflow** (`ci.yml`) - Runs on every push and pull request
2. **Release Workflow** (`release.yml`) - Triggered by version tags
3. **Dependencies Workflow** (`dependencies.yml`) - Weekly dependency updates
4. **Docker Workflow** (`docker.yml`) - Builds and publishes Docker images

## Workflows

### CI Workflow

**Triggers:**
- Push to `main` or `develop` branches
- Pull requests to `main` or `develop` branches

**Jobs:**
- **Test Suite**: Runs tests across multiple OS (Ubuntu, Windows, macOS) and Rust versions (stable, beta)
- **Security Audit**: Performs security vulnerability scanning using `cargo-audit`
- **Code Coverage**: Generates coverage reports and uploads to Codecov
- **Performance Benchmarks**: Runs benchmarks on pull requests
- **MSRV Check**: Validates Minimum Supported Rust Version compatibility

**Quality Checks:**
- Code formatting with `rustfmt`
- Linting with `clippy`
- Documentation tests
- All features testing

### Release Workflow

**Triggers:**
- Git tags matching pattern `v*.*.*` (e.g., `v1.0.0`)

**Jobs:**
- **Create Release**: Creates a GitHub release
- **Build and Upload**: Cross-compiles binaries for multiple platforms:
  - Linux (x86_64-unknown-linux-gnu, x86_64-unknown-linux-musl)
  - Windows (x86_64-pc-windows-msvc)
  - macOS (x86_64-apple-darwin, aarch64-apple-darwin)
- **Publish Crates**: Publishes all workspace crates to crates.io

### Dependencies Workflow

**Triggers:**
- Weekly schedule (Mondays at 9 AM UTC)
- Manual trigger via workflow_dispatch

**Jobs:**
- Updates all dependencies to latest versions
- Runs tests to ensure compatibility
- Creates a pull request with changes

### Docker Workflow

**Triggers:**
- Push to `main` branch
- Version tags
- Pull requests to `main` branch

**Jobs:**
- Builds multi-architecture Docker images (amd64, arm64)
- Publishes to GitHub Container Registry (ghcr.io)
- Uses build cache for faster builds

## Setup Requirements

### Repository Secrets

The following secrets need to be configured in your GitHub repository:

1. **CARGO_REGISTRY_TOKEN**: Token for publishing to crates.io
   - Go to [crates.io](https://crates.io/me) and generate an API token
   - Add it as a repository secret

2. **CODECOV_TOKEN**: Token for uploading coverage reports
   - Sign up at [Codecov](https://codecov.io/)
   - Add your repository and get the upload token
   - Add it as a repository secret

### Branch Protection

It's recommended to set up branch protection rules for the `main` branch:

1. Go to Settings → Branches in your GitHub repository
2. Add a branch protection rule for `main`
3. Enable:
   - Require status checks to pass before merging
   - Require branches to be up to date before merging
   - Include administrators

### Required Status Checks

Add these status checks as required:
- `Test Suite (ubuntu-latest, stable)`
- `Security Audit`
- `Code Coverage`

## Release Process

### Creating a Release

1. **Update Version Numbers**: Update version in all `Cargo.toml` files
2. **Update Changelog**: Document changes in CHANGELOG.md
3. **Create and Push Tag**:
   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   ```
4. **Automatic Process**: The release workflow will automatically:
   - Create a GitHub release
   - Build and upload binaries for all platforms
   - Publish crates to crates.io

### Version Numbering

Follow [Semantic Versioning](https://semver.org/):
- `MAJOR.MINOR.PATCH`
- MAJOR: Breaking changes
- MINOR: New features (backward compatible)
- PATCH: Bug fixes (backward compatible)

## Docker Usage

### Building Locally

```bash
docker build -t irongate .
```

### Running the Container

```bash
docker run -p 8080:8080 irongate
```

### Using Published Images

Images are available at `ghcr.io/[username]/irongate`:

```bash
docker pull ghcr.io/[username]/irongate:latest
docker run -p 8080:8080 ghcr.io/[username]/irongate:latest
```

## Monitoring and Maintenance

### Coverage Reports

- Coverage reports are automatically uploaded to Codecov
- View reports at: `https://codecov.io/gh/[username]/irongate`

### Security Scanning

- Security audits run automatically on every CI build
- Review security advisories at: `https://github.com/[username]/irongate/security/advisories`

### Dependency Updates

- Dependencies are automatically checked weekly
- Review and merge dependency update PRs promptly
- Monitor for breaking changes in major version updates

## Troubleshooting

### Common Issues

1. **Build Failures**:
   - Check Rust version compatibility
   - Verify all dependencies are available
   - Review clippy warnings and errors

2. **Test Failures**:
   - Ensure tests are platform-agnostic
   - Check for race conditions in concurrent tests
   - Verify test data and fixtures

3. **Release Issues**:
   - Ensure version numbers are consistent across all crates
   - Check that CARGO_REGISTRY_TOKEN is valid
   - Verify crate dependencies are published first

4. **Docker Build Issues**:
   - Check Dockerfile syntax
   - Verify base image availability
   - Review .dockerignore patterns

### Getting Help

- Check GitHub Actions logs for detailed error messages
- Review the [GitHub Actions documentation](https://docs.github.com/en/actions)
- Consult the [Rust CI/CD best practices](https://doc.rust-lang.org/cargo/guide/continuous-integration.html)

## Future Improvements

- [ ] Add integration tests
- [ ] Implement staging environment deployment
- [ ] Add performance regression detection
- [ ] Set up automated security scanning with Dependabot
- [ ] Add cross-compilation testing
- [ ] Implement canary deployments
