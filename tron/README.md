# Tron Platform Helm Chart

![Release Helm Chart](https://github.com/grid-labs-tech/charts/workflows/Release%20Helm%20Chart/badge.svg)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/grid-labs-tech)](https://artifacthub.io/packages/search?repo=grid-labs-tech)

This Helm chart installs [Tron Platform](https://github.com/grid-labs-tech/tron), an Internal Developer Platform that simplifies application delivery on Kubernetes by providing a clean abstraction for workloads, networking, scaling, and exposure.

## Architecture

![Tron Platform Architecture](docs/architecture.svg)

The architecture diagram above illustrates the complete Tron Platform deployment on Kubernetes, including:

- **External Access**: Users and developers accessing the platform
- **Ingress/Gateway API**: Traffic routing and TLS termination
- **Frontend**: Portal service (React application)
- **Backend**: API service (FastAPI)
- **Data Layer**: PostgreSQL database with persistent storage
- **Configuration**: ConfigMaps and Secrets for application configuration
- **Management**: HPA (autoscaling), PDB (high availability), and NetworkPolicy (security)
- **Monitoring**: Prometheus integration via ServiceMonitor

## Prerequisites

- Kubernetes 1.24+
- Helm 3.0+
- PostgreSQL (included via subchart or external)

## Installation

### Via Artifact Hub

This chart is available on [Artifact Hub](https://artifacthub.io/packages/helm/grid-labs-tech/tron):

```bash
helm repo add grid-labs-tech https://grid-labs-tech.github.io/charts
helm repo update
helm install tron grid-labs-tech/tron
```

### Basic Installation

```bash
helm repo add grid-labs-tech https://grid-labs-tech.github.io/charts
helm repo update
helm install tron grid-labs-tech/tron
```

### Installation with Custom Values

```bash
helm install tron grid-labs-tech/tron -f my-values.yaml
```

### Installation in a Specific Namespace

```bash
helm install tron grid-labs-tech/tron --namespace tron --create-namespace
```

## Uninstallation

```bash
helm uninstall tron
```

## Configuration

### Main Values

| Parameter | Description | Default |
|-----------|-----------|--------|
| `api.enabled` | Enable API deployment | `true` |
| `api.replicaCount` | Number of API replicas | `2` |
| `api.image.repository` | API image repository | `grid-labs-tech/tron-api` |
| `api.image.tag` | API image tag | `latest` |
| `api.service.type` | API service type | `ClusterIP` |
| `api.service.port` | API service port | `8000` |
| `api.ingress.enabled` | Enable Ingress for API | `false` |
| `api.gateway.enabled` | Enable Gateway API for API | `true` |
| `portal.enabled` | Enable Portal deployment | `true` |
| `portal.replicaCount` | Number of Portal replicas | `2` |
| `portal.image.repository` | Portal image repository | `grid-labs-tech/tron-portal` |
| `portal.image.tag` | Portal image tag | `latest` |
| `portal.service.type` | Portal service type | `ClusterIP` |
| `portal.service.port` | Portal service port | `3000` |
| `portal.ingress.enabled` | Enable Ingress for Portal | `false` |
| `portal.gateway.enabled` | Enable Gateway API for Portal | `true` |
| `postgresql.enabled` | Enable PostgreSQL subchart | `true` |
| `postgresql.auth.database` | Database name | `tron` |
| `postgresql.auth.username` | Database username | `tron` |
| `postgresql.auth.password` | Database password | `""` (auto-generated) |
| `postgresql.primary.persistence.size` | PostgreSQL volume size | `20Gi` |
| `config.admin.email` | Default admin email | `admin@example.com` |
| `config.admin.password` | Default admin password | `ChangeMe123!` (⚠️ Change in production!) |

### Resources and Limits

By default, resources are configured as follows:

**API:**
- Requests: CPU 500m, Memory 512Mi
- Limits: CPU 1000m, Memory 1Gi

**Portal:**
- Requests: CPU 250m, Memory 256Mi
- Limits: CPU 500m, Memory 512Mi

**PostgreSQL:**
- Requests: CPU 500m, Memory 512Mi
- Limits: CPU 1000m, Memory 1Gi

### Autoscaling

Autoscaling is enabled by default for API and Portal:

```yaml
api:
  autoscaling:
    enabled: true
    minReplicas: 2
    maxReplicas: 10
    targetCPUUtilizationPercentage: 80
    targetMemoryUtilizationPercentage: 80
```

### Gateway API (Default)

By default, the chart uses Kubernetes Gateway API to expose services. To configure:

```yaml
api:
  gateway:
    enabled: true
    gatewayRef:
      name: my-gateway
      namespace: default  # Optional, uses release namespace if not specified
    hostnames:
      - api.tron.example.com
    rules:
      - path: /
        pathType: PathPrefix
    tls:
      enabled: true
      mode: Terminate
      certificateRefs:
        - name: tron-api-tls
          kind: Secret

portal:
  gateway:
    enabled: true
    gatewayRef:
      name: my-gateway
      namespace: default
    hostnames:
      - portal.tron.example.com
    rules:
      - path: /
        pathType: PathPrefix
    tls:
      enabled: true
      mode: Terminate
      certificateRefs:
        - name: tron-portal-tls
          kind: Secret
```

**Note**: To use Gateway API, you need to have Gateway API CRDs installed in your cluster. The chart does not create the Gateway resource, only the HTTPRoutes that reference an existing Gateway.

### Ingress Controller (Alternative)

The chart also supports traditional Ingress Controller as an alternative to Gateway API. To use Ingress:

```yaml
api:
  gateway:
    enabled: false  # Disable Gateway API
  ingress:
    enabled: true
    className: nginx
    hosts:
      - host: api.tron.example.com
        paths:
          - path: /
            pathType: Prefix
    tls:
      - secretName: tron-api-tls
        hosts:
          - api.tron.example.com

portal:
  gateway:
    enabled: false  # Disable Gateway API
  ingress:
    enabled: true
    className: nginx
    hosts:
      - host: portal.tron.example.com
        paths:
          - path: /
            pathType: Prefix
    tls:
      - secretName: tron-portal-tls
        hosts:
          - portal.tron.example.com
```

See `values-ingress.yaml` for a complete example configuration using Ingress Controller.

### External Database

If you prefer to use an external PostgreSQL database:

```yaml
postgresql:
  enabled: false

externalDatabase:
  enabled: true
  host: postgres.example.com
  port: 5432
  database: tron
  username: tron
  password: "your-secure-password"
  # Or use an existing Secret:
  existingSecret: my-postgres-secret
  secretKeys:
    passwordKey: password
```

### Security

#### Service Account

A Service Account is created automatically. You can disable it or use an existing one:

```yaml
serviceAccount:
  create: true
  name: ""
  annotations: {}
```

#### Network Policy

To enable Network Policies:

```yaml
networkPolicy:
  enabled: true
  ingress:
    - from:
      - namespaceSelector:
          matchLabels:
            name: allowed-namespace
      ports:
        - protocol: TCP
          port: 8000
  egress:
    - {}
```

#### Security Context

Pods run with restrictive security contexts by default:

```yaml
api:
  securityContext:
    runAsNonRoot: true
    runAsUser: 1000
    fsGroup: 1000
    seccompProfile:
      type: RuntimeDefault
  
  containerSecurityContext:
    allowPrivilegeEscalation: false
    readOnlyRootFilesystem: false
    capabilities:
      drop:
        - ALL
```

### Health Checks

Health checks (liveness, readiness, and startup probes) are configured by default:

```yaml
api:
  livenessProbe:
    httpGet:
      path: /health
      port: http
    initialDelaySeconds: 30
    periodSeconds: 10
  
  readinessProbe:
    httpGet:
      path: /health
      port: http
    initialDelaySeconds: 10
    periodSeconds: 5
  
  startupProbe:
    httpGet:
      path: /health
      port: http
    initialDelaySeconds: 10
    periodSeconds: 5
    failureThreshold: 30
```

### Pod Disruption Budget

PDBs are enabled by default to ensure high availability:

```yaml
api:
  podDisruptionBudget:
    enabled: true
    minAvailable: 1
```

### Monitoring

To enable ServiceMonitor (Prometheus Operator):

```yaml
serviceMonitor:
  enabled: true
  interval: 30s
  scrapeTimeout: 10s
  labels: {}
```

## Configuration Examples

### Development

```yaml
api:
  replicaCount: 1
  resources:
    requests:
      cpu: 250m
      memory: 256Mi
    limits:
      cpu: 500m
      memory: 512Mi
  autoscaling:
    enabled: false

portal:
  replicaCount: 1
  resources:
    requests:
      cpu: 100m
      memory: 128Mi
    limits:
      cpu: 250m
      memory: 256Mi
  autoscaling:
    enabled: false

postgresql:
  primary:
    persistence:
      size: 10Gi
```

### Production

```yaml
api:
  replicaCount: 3
  resources:
    requests:
      cpu: 1000m
      memory: 1Gi
    limits:
      cpu: 2000m
      memory: 2Gi
  autoscaling:
    enabled: true
    minReplicas: 3
    maxReplicas: 20

portal:
  replicaCount: 3
  resources:
    requests:
      cpu: 500m
      memory: 512Mi
    limits:
      cpu: 1000m
      memory: 1Gi
  autoscaling:
    enabled: true
    minReplicas: 3
    maxReplicas: 15

postgresql:
  primary:
    persistence:
      size: 100Gi
    resources:
      requests:
        cpu: 1000m
        memory: 2Gi
      limits:
        cpu: 2000m
        memory: 4Gi

api:
  gateway:
    enabled: true
    gatewayRef:
      name: production-gateway
      namespace: gateway-system
    hostnames:
      - api.tron.example.com
    tls:
      enabled: true
      mode: Terminate
      certificateRefs:
        - name: tron-api-tls
          kind: Secret

portal:
  gateway:
    enabled: true
    gatewayRef:
      name: production-gateway
      namespace: gateway-system
    hostnames:
      - portal.tron.example.com
    tls:
      enabled: true
      mode: Terminate
      certificateRefs:
        - name: tron-portal-tls
          kind: Secret

networkPolicy:
  enabled: true
```

## Troubleshooting

### Check Pod Status

```bash
kubectl get pods -l app.kubernetes.io/name=tron
```

### Check Logs

```bash
# API logs
kubectl logs -l app.kubernetes.io/component=api

# Portal logs
kubectl logs -l app.kubernetes.io/component=portal
```

### Check Configuration

```bash
helm get values tron
```

### Test Connection

```bash
helm test tron
```

## Artifact Hub

This chart is available on [Artifact Hub](https://artifacthub.io/packages/helm/grid-labs-tech/tron).

### Chart Features

- ✅ Support for Gateway API (default) and Ingress Controller
- ✅ Horizontal Pod Autoscaler (HPA)
- ✅ Pod Disruption Budgets
- ✅ Network Policies
- ✅ Restrictive security contexts
- ✅ ServiceMonitor for Prometheus
- ✅ Complete health checks
- ✅ Integrated PostgreSQL subchart
- ✅ External database support

## Support

For questions, issues, or contributions, visit:
- [GitHub Repository](https://github.com/grid-labs-tech/tron)
- [Documentation](https://github.com/grid-labs-tech/tron#readme)
- [Artifact Hub](https://artifacthub.io/packages/helm/grid-labs-tech/tron)

## License

This chart is licensed under the [Apache License 2.0](LICENSE).
