#!/bin/bash
# Script to package Helm chart and generate repository index
# Usage: ./scripts/package-chart.sh [REPO_URL]

set -e

CHART_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$CHART_DIR"

CHART_NAME="tron"
CHART_VERSION=$(grep '^version:' Chart.yaml | awk '{print $2}')
REPO_URL="${1:-https://grid-labs-tech.github.io/charts}"

echo "📦 Packaging Helm chart..."
echo "Chart: ${CHART_NAME}"
echo "Version: ${CHART_VERSION}"
echo "Repository URL: ${REPO_URL}"
echo ""

# Update dependencies first
echo "📥 Updating chart dependencies..."
helm dependency update

# Package the chart
echo "📦 Creating chart package..."
helm package . --destination /tmp

PACKAGE_FILE="/tmp/${CHART_NAME}-${CHART_VERSION}.tgz"

if [ ! -f "$PACKAGE_FILE" ]; then
    echo "❌ Error: Package file not found: $PACKAGE_FILE"
    exit 1
fi

echo "✅ Chart packaged: $PACKAGE_FILE"
echo ""
echo "📋 Next steps:"
echo "1. Copy the package to your chart repository:"
echo "   cp $PACKAGE_FILE /path/to/chart-repo/"
echo ""
echo "2. Generate or update the repository index:"
echo "   cd /path/to/chart-repo"
echo "   helm repo index . --url ${REPO_URL}"
echo ""
echo "3. Commit and push to your repository"
echo ""
echo "4. Add the repository to Artifact Hub:"
echo "   URL: ${REPO_URL}"
