# Tron Platform Helm Charts

[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/grid-labs-tech)](https://artifacthub.io/packages/search?repo=grid-labs-tech)

This repository contains Helm charts for the [Tron Platform](https://github.com/grid-labs-tech/tron) ecosystem.

## 📦 Available Charts

### [tron](./tron/)

The main Tron Platform Helm chart that installs the complete Internal Developer Platform on Kubernetes.

**Quick Install:**
```bash
helm repo add grid-labs-tech https://grid-labs-tech.github.io/charts
helm repo update
helm install tron grid-labs-tech/tron
```

See the [tron chart documentation](./tron/README.md) for detailed installation and configuration options.

## 🚀 Getting Started

### Add the Repository

```bash
helm repo add grid-labs-tech https://grid-labs-tech.github.io/charts
helm repo update
```

### Install a Chart

```bash
# Install Tron Platform
helm install tron grid-labs-tech/tron

# Install with custom values
helm install tron grid-labs-tech/tron -f my-values.yaml

# Install in a specific namespace
helm install tron grid-labs-tech/tron --namespace tron --create-namespace
```

### Upgrade a Chart

```bash
helm upgrade tron grid-labs-tech/tron

# Upgrade with custom values
helm upgrade tron grid-labs-tech/tron -f my-values.yaml
```

### Uninstall a Chart

```bash
helm uninstall tron
```

## 📚 Documentation

- [Tron Platform Chart Documentation](./tron/README.md)
- [Tron Platform Project](https://github.com/grid-labs-tech/tron)

## 🔗 Artifact Hub

All charts are also available on [Artifact Hub](https://artifacthub.io):

- [Tron Platform Chart](https://artifacthub.io/packages/helm/grid-labs-tech/tron)

## 🤝 Contributing

Contributions are welcome! Please see our [Contributors Guide](CONTRIBUTORS.md) for detailed information on how to contribute to this Helm charts repository.

For the main Tron Platform project, see the [contributing guidelines](https://github.com/grid-labs-tech/tron/blob/main/CONTRIBUTING.md).

## 👥 Contributors

Thank you to all contributors who have helped improve the Tron Platform Helm Charts!

<!-- Contributors list with avatars -->
<a href="https://github.com/grid-labs-tech/charts/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=grid-labs-tech/charts" alt="Contributors" />
</a>

Made with [contrib.rocks](https://contrib.rocks).

## 📄 License

This project is licensed under the [Apache License 2.0](./LICENSE).

## 🔗 Links

- **Main Project**: [grid-labs-tech/tron](https://github.com/grid-labs-tech/tron)
- **Charts Repository**: [grid-labs-tech/charts](https://github.com/grid-labs-tech/charts)
- **Documentation**: [Tron Platform Docs](https://github.com/grid-labs-tech/tron#readme)
