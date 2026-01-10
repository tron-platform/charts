# Tron Platform Helm Charts

[![Release Helm Chart](https://github.com/tron-platform/charts/workflows/Release%20Helm%20Chart/badge.svg)](https://github.com/tron-platform/charts/actions)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/tron-platform)](https://artifacthub.io/packages/search?repo=tron-platform)

This repository contains Helm charts for the [Tron Platform](https://github.com/tron-platform/tron) ecosystem.

## 📦 Available Charts

### [tron](./tron/)

The main Tron Platform Helm chart that installs the complete Internal Developer Platform on Kubernetes.

**Quick Install:**
```bash
helm repo add tron-platform https://tron-platform.github.io/charts
helm repo update
helm install tron tron-platform/tron
```

See the [tron chart documentation](./tron/README.md) for detailed installation and configuration options.

## 🚀 Getting Started

### Add the Repository

```bash
helm repo add tron-platform https://tron-platform.github.io/charts
helm repo update
```

### Install a Chart

```bash
# Install Tron Platform
helm install tron tron-platform/tron

# Install with custom values
helm install tron tron-platform/tron -f my-values.yaml

# Install in a specific namespace
helm install tron tron-platform/tron --namespace tron --create-namespace
```

### Upgrade a Chart

```bash
helm upgrade tron tron-platform/tron

# Upgrade with custom values
helm upgrade tron tron-platform/tron -f my-values.yaml
```

### Uninstall a Chart

```bash
helm uninstall tron
```

## 📚 Documentation

- [Tron Platform Chart Documentation](./tron/README.md)
- [Tron Platform Project](https://github.com/tron-platform/tron)

## 🔗 Artifact Hub

All charts are also available on [Artifact Hub](https://artifacthub.io):

- [Tron Platform Chart](https://artifacthub.io/packages/helm/tron-platform/tron)

## 🤝 Contributing

Contributions are welcome! Please see the [contributing guidelines](https://github.com/tron-platform/tron/blob/main/CONTRIBUTING.md) for more information.

## 📄 License

This project is licensed under the [Apache License 2.0](./LICENSE).

## 🔗 Links

- **Main Project**: [tron-platform/tron](https://github.com/tron-platform/tron)
- **Charts Repository**: [tron-platform/charts](https://github.com/tron-platform/charts)
- **Documentation**: [Tron Platform Docs](https://github.com/tron-platform/tron#readme)
