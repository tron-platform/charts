{{/*
Expand the name of the chart.
*/}}
{{- define "tron.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "tron.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "tron.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "tron.labels" -}}
helm.sh/chart: {{ include "tron.chart" . }}
{{ include "tron.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "tron.selectorLabels" -}}
app.kubernetes.io/name: {{ include "tron.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
API labels
*/}}
{{- define "tron.api.labels" -}}
helm.sh/chart: {{ include "tron.chart" . }}
{{ include "tron.api.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: api
{{- end }}

{{/*
API selector labels
*/}}
{{- define "tron.api.selectorLabels" -}}
app.kubernetes.io/name: {{ include "tron.name" . }}-api
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: api
{{- end }}

{{/*
Portal labels
*/}}
{{- define "tron.portal.labels" -}}
helm.sh/chart: {{ include "tron.chart" . }}
{{ include "tron.portal.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: portal
{{- end }}

{{/*
Portal selector labels
*/}}
{{- define "tron.portal.selectorLabels" -}}
app.kubernetes.io/name: {{ include "tron.name" . }}-portal
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: portal
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "tron.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "tron.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
API image
*/}}
{{- define "tron.api.image" -}}
{{- $registry := .Values.global.imageRegistry | default .Values.api.image.registry -}}
{{- $tag := .Values.api.image.tag | default "latest" -}}
{{- if $registry }}
{{- printf "%s/%s:%s" $registry .Values.api.image.repository $tag }}
{{- else }}
{{- printf "%s:%s" .Values.api.image.repository $tag }}
{{- end }}
{{- end }}

{{/*
Portal image
*/}}
{{- define "tron.portal.image" -}}
{{- $registry := .Values.global.imageRegistry | default .Values.portal.image.registry -}}
{{- $tag := .Values.portal.image.tag | default "latest" -}}
{{- if $registry }}
{{- printf "%s/%s:%s" $registry .Values.portal.image.repository $tag }}
{{- else }}
{{- printf "%s:%s" .Values.portal.image.repository $tag }}
{{- end }}
{{- end }}

{{/*
Database connection string
*/}}
{{- define "tron.database.host" -}}
{{- if .Values.postgresql.enabled }}
{{- printf "%s-postgresql" (include "tron.fullname" .) }}
{{- else if .Values.externalDatabase.enabled }}
{{- .Values.externalDatabase.host }}
{{- else }}
{{- .Values.config.database.host }}
{{- end }}
{{- end }}

{{/*
Database port
*/}}
{{- define "tron.database.port" -}}
{{- if .Values.postgresql.enabled }}
{{- "5432" }}
{{- else if .Values.externalDatabase.enabled }}
{{- .Values.externalDatabase.port | toString }}
{{- else }}
{{- .Values.config.database.port | toString }}
{{- end }}
{{- end }}

{{/*
Database name
*/}}
{{- define "tron.database.name" -}}
{{- if .Values.postgresql.enabled }}
{{- .Values.postgresql.auth.database }}
{{- else if .Values.externalDatabase.enabled }}
{{- .Values.externalDatabase.database }}
{{- else }}
{{- .Values.config.database.name }}
{{- end }}
{{- end }}

{{/*
Database user
*/}}
{{- define "tron.database.user" -}}
{{- if .Values.postgresql.enabled }}
{{- .Values.postgresql.auth.username }}
{{- else if .Values.externalDatabase.enabled }}
{{- .Values.externalDatabase.username }}
{{- else }}
{{- .Values.config.database.user }}
{{- end }}
{{- end }}

{{/*
Database password secret name
*/}}
{{- define "tron.database.secretName" -}}
{{- if .Values.postgresql.enabled }}
{{- printf "%s-postgresql" (include "tron.fullname" .) }}
{{- else if .Values.externalDatabase.existingSecret }}
{{- .Values.externalDatabase.existingSecret }}
{{- else }}
{{- printf "%s-database" (include "tron.fullname" .) }}
{{- end }}
{{- end }}

{{/*
Database password key
*/}}
{{- define "tron.database.passwordKey" -}}
{{- if .Values.postgresql.enabled }}
{{- "postgres-password" }}
{{- else if .Values.externalDatabase.existingSecret }}
{{- .Values.externalDatabase.secretKeys.passwordKey }}
{{- else }}
{{- "password" }}
{{- end }}
{{- end }}

{{/*
Generate JWT secret if not provided
*/}}
{{- define "tron.jwt.secret" -}}
{{- if .Values.config.jwt.secret }}
{{- .Values.config.jwt.secret }}
{{- else }}
{{- $secret := (lookup "v1" "Secret" .Release.Namespace (printf "%s-jwt" (include "tron.fullname" .))) }}
{{- if $secret }}
{{- index $secret.data "secret" | b64dec }}
{{- else }}
{{- randAlphaNum 32 }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Generate API token secret if not provided
*/}}
{{- define "tron.apiToken.secret" -}}
{{- if .Values.config.apiToken.secret }}
{{- .Values.config.apiToken.secret }}
{{- else }}
{{- $secret := (lookup "v1" "Secret" .Release.Namespace (printf "%s-api-token" (include "tron.fullname" .))) }}
{{- if $secret }}
{{- index $secret.data "secret" | b64dec }}
{{- else }}
{{- randAlphaNum 32 }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Internal API URL (for Portal to access API via cluster Service)
*/}}
{{- define "tron.api.internalUrl" -}}
{{- printf "http://%s-api:%d" (include "tron.fullname" .) (.Values.api.service.port | int) }}
{{- end }}

{{/*
Internal Portal URL
*/}}
{{- define "tron.portal.internalUrl" -}}
{{- printf "http://%s-portal:%d" (include "tron.fullname" .) (.Values.portal.service.port | int) }}
{{- end }}
