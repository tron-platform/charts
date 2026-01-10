# Contributors

Thank you to all the contributors who have helped make the Tron Platform Helm Charts better! 🎉

# How to Contribute

We welcome contributions of all kinds! Whether you're fixing bugs, adding features, improving documentation, or suggesting enhancements, your help is appreciated.

## Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/YOUR_USERNAME/charts.git
   cd charts
   ```
3. **Add the upstream remote**:
   ```bash
   git remote add upstream https://github.com/grid-labs-tech/charts.git
   ```
4. **Create a branch** for your changes:
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/your-bug-fix
   ```

## Development Workflow

### Prerequisites

- **Helm 3.0+** installed
- **Kubernetes cluster** (local or remote) for testing
- **kubectl** configured
- Basic knowledge of Helm charts and Kubernetes

### Making Changes

1. **Make your changes** to the chart files
2. **Update the version** in `Chart.yaml` following [Semantic Versioning](https://semver.org/):
   - **PATCH** (0.1.0 → 0.1.1): Bug fixes, minor improvements
   - **MINOR** (0.1.0 → 0.2.0): New features, backward compatible
   - **MAJOR** (0.1.0 → 1.0.0): Breaking changes
3. **Update CHANGELOG.md** with your changes
4. **Test your changes** locally (see Testing section below)

### Testing Your Changes

Before submitting a pull request, ensure your changes work correctly:

```bash
# Navigate to the chart directory
cd tron

# Update dependencies
helm dependency update

# Lint the chart
helm lint .

# Dry-run installation
helm install tron . --dry-run --debug

# Test template rendering
helm template tron . --debug

# If you have a Kubernetes cluster, test actual installation
helm install tron . --namespace tron --create-namespace
helm test tron
helm uninstall tron
```

### Code Standards

- **Follow Helm best practices**: Use standard Helm chart structure
- **Use proper indentation**: 2 spaces for YAML files
- **Validate YAML syntax**: Ensure no syntax errors
- **Document your changes**: Update README.md and CHANGELOG.md
- **Use meaningful commit messages**: Follow [Conventional Commits](https://www.conventionalcommits.org/)
  - `feat: add support for custom annotations`
  - `fix: correct resource limits calculation`
  - `docs: update installation instructions`
  - `chore: update dependencies`

### Chart Structure Standards

- **Templates**: Use proper Go templating, avoid hardcoded values
- **Values**: Provide sensible defaults, document all options
- **Security**: Follow security best practices (non-root users, read-only filesystems, etc.)
- **Resources**: Set appropriate resource requests and limits
- **Health Checks**: Include liveness, readiness, and startup probes
- **Labels**: Use standard Kubernetes labels (`app.kubernetes.io/*`)

### Submitting Changes

1. **Commit your changes**:
   ```bash
   git add .
   git commit -m "feat: add support for custom resource annotations"
   ```

2. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

3. **Create a Pull Request** on GitHub:
   - Provide a clear title and description
   - Reference any related issues
   - Include screenshots or examples if applicable
   - Ensure all CI checks pass

### Pull Request Guidelines

- **One feature/fix per PR**: Keep PRs focused and manageable
- **Update documentation**: Include README and CHANGELOG updates
- **Add tests**: Include test cases when applicable
- **Follow the PR template**: Fill out all required information
- **Respond to feedback**: Be open to suggestions and improvements

## Types of Contributions

### 🐛 Bug Reports

- Use the GitHub issue tracker
- Provide clear steps to reproduce
- Include error messages and logs
- Specify your environment (Kubernetes version, Helm version, etc.)

### ✨ Feature Requests

- Open an issue first to discuss the feature
- Explain the use case and benefits
- Consider backward compatibility
- Be open to alternative approaches

### 📝 Documentation

- Fix typos and improve clarity
- Add examples and use cases
- Improve code comments
- Translate documentation (if applicable)

### 🔧 Code Contributions

- Fix bugs
- Add new features
- Improve existing functionality
- Refactor code for better maintainability

## Review Process

1. **Automated checks**: CI/CD pipeline runs linting and tests
2. **Code review**: Maintainers review your changes
3. **Feedback**: Address any requested changes
4. **Approval**: Once approved, changes are merged
5. **Release**: Chart version is released automatically

## Recognition

Contributors will be recognized in:
- This CONTRIBUTORS.md file
- Release notes (for significant contributions)
- GitHub contributors page

To be added to this file, simply make a contribution that gets merged!

## Questions?

- **GitHub Issues**: For bug reports and feature requests
- **GitHub Discussions**: For questions and general discussion
- **Main Project**: [grid-labs-tech/tron](https://github.com/grid-labs-tech/tron)

## Code of Conduct

This project follows the [Contributor Covenant Code of Conduct](https://www.contributor-covenant.org/). By participating, you are expected to uphold this code.

## License

By contributing, you agree that your contributions will be licensed under the [Apache License 2.0](LICENSE).

---

## Contributors

### Contributors

Thank you to all contributors who have helped improve the Tron Platform Helm Charts!

<!-- Contributors list with avatars -->
<a href="https://github.com/grid-labs-tech/charts/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=grid-labs-tech/charts" alt="Contributors" />
</a>

Made with [contrib.rocks](https://contrib.rocks).

---

*Thank you for contributing to Tron Platform Helm Charts! Your efforts help make Kubernetes deployments easier for everyone.* 🙏
