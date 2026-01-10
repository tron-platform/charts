# Publishing to Artifact Hub

This document describes how to publish this chart to Artifact Hub.

## Prerequisites

1. Account on [Artifact Hub](https://artifacthub.io)
2. GitHub repository with the chart
3. Helm 3.0+

## Publishing Steps

### 1. Prepare the Repository

The chart is already configured with the necessary annotations in `Chart.yaml`:

- `artifacthub.io/category`: Chart category
- `artifacthub.io/changes`: Changelog
- `artifacthub.io/license`: License
- `artifacthub.io/images`: Images used
- `artifacthub.io/operator`: Whether it's an operator
- `artifacthub.io/prerelease`: Whether it's a pre-release version

### 2. Create a Chart Repository

You need to host the charts in an HTTP/HTTPS repository. Options:

#### Option A: GitHub Pages

1. Create a `gh-pages` branch in the repository
2. Configure GitHub Pages to serve from the `gh-pages` branch
3. Use `helm package` and `helm repo index` to generate the index

#### Option B: GitHub Releases

1. Create releases on GitHub with the chart `.tgz` files
2. Use the releases URL as the repository

#### Option C: Own HTTP Server

1. Host the charts on an HTTP/HTTPS server
2. Ensure the `index.yaml` file is accessible

### 3. Generate Chart Package

```bash
# In the chart directory
helm package .

# Generate repository index
helm repo index . --url https://charts.tron-platform.io
```

### 4. Add Repository to Artifact Hub

1. Access [Artifact Hub](https://artifacthub.io)
2. Log in
3. Go to "Control Panel" > "Repositories"
4. Click "Add repository"
5. Fill in:
   - **Name**: tron-platform
   - **Display name**: Tron Platform
   - **URL**: https://charts.tron-platform.io (or your URL)
   - **Kind**: Helm charts
   - **Description**: Internal Developer Platform for Kubernetes

### 5. Verify Publication

After adding the repository, Artifact Hub will:
1. Automatically index the chart
2. Verify annotations in Chart.yaml
3. Display the chart in the interface

### 6. Update Versions

To publish new versions:

1. Update the version in `Chart.yaml`
2. Update the changelog in `artifacthub.io/changes`
3. Generate the new package: `helm package .`
4. Update the index: `helm repo index . --url https://charts.tron-platform.io`
5. Commit and push changes
6. Artifact Hub will update automatically

## Repository Structure

```
charts/
├── tron/
│   ├── Chart.yaml
│   ├── values.yaml
│   ├── templates/
│   └── ...
├── index.yaml
└── tron-0.1.0.tgz
```

## Automation Script

Example script to automate the process:

```bash
#!/bin/bash
set -e

CHART_NAME="tron"
CHART_VERSION=$(grep '^version:' Chart.yaml | awk '{print $2}')
REPO_URL="https://charts.tron-platform.io"

# Package chart
helm package .

# Update index
helm repo index . --url ${REPO_URL}

echo "Chart ${CHART_NAME} version ${CHART_VERSION} packaged and indexed"
echo "Commit and push to publish to Artifact Hub"
```

## Verification

After publishing, verify:

1. The chart appears on Artifact Hub
2. Information is correct (description, images, etc.)
3. Links work
4. Installation works: `helm install tron tron-platform/tron`

## Resources

- [Artifact Hub Documentation](https://artifacthub.io/docs)
- [Helm Chart Best Practices](https://helm.sh/docs/chart_best_practices/)
- [Artifact Hub Annotations](https://artifacthub.io/docs/topics/annotations/helm/)
