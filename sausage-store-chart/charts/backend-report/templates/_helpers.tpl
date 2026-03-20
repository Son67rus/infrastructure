{{/* sausage-store-chart/charts/backend-report/templates/_helpers.tpl */}}

{{/* Expand the name of the chart */}}
{{- define "backend-report.name" -}}
{{- default .Chart.Name .Values.name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/* Create a default fully qualified app name */}}
{{- define "backend-report.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.name }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/* Common labels */}}
{{- define "backend-report.labels" -}}
helm.sh/chart: {{ include "backend-report.chart" . }}
{{ include "backend-report.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: backend-report
app.kubernetes.io/part-of: sausage-store
env: {{ .Values.global.environment | default "production" }}
{{- end }}

{{/* Selector labels */}}
{{- define "backend-report.selectorLabels" -}}
app.kubernetes.io/name: {{ include "backend-report.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/* Create chart name and version */}}
{{- define "backend-report.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/* Standard Kubernetes labels */}}
{{- define "backend-report.standardLabels" -}}
app.kubernetes.io/name: {{ include "backend-report.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ include "backend-report.chart" . }}
app.kubernetes.io/component: backend-report
app.kubernetes.io/part-of: sausage-store
env: {{ .Values.global.environment | default "production" }}
{{- end }}