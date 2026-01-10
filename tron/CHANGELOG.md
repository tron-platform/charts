# Changelog

All notable changes to this Helm chart will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2025-01-XX

### Added
- Initial release of Tron Platform Helm chart
- Support for API and Portal deployments
- PostgreSQL subchart integration
- Horizontal Pod Autoscaler (HPA) support
- Pod Disruption Budget (PDB) support
- Network Policy support
- Ingress configuration for API and Portal
- ServiceMonitor for Prometheus integration
- Health checks (liveness, readiness, startup probes)
- Security contexts and best practices
- Comprehensive documentation
- Example values files for development and production

### Security
- Security contexts with non-root user
- Read-only root filesystem where possible
- Dropped all capabilities
- Network policies support
- Service account with minimal permissions
