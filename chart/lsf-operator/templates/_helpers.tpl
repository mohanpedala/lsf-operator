{{/*
Chart name, truncated to 63 chars.
*/}}
{{- define "lsf-operator.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Fully qualified app name, truncated to 63 chars.
*/}}
{{- define "lsf-operator.fullname" -}}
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
Common labels applied to all resources.
*/}}
{{- define "lsf-operator.labels" -}}
app.kubernetes.io/name: "ibm-spectrum-lsf"
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
release: {{ .Release.Name }}
{{- end }}

{{/*
Selector labels for the operator deployment.
*/}}
{{- define "lsf-operator.selectorLabels" -}}
name: {{ include "lsf-operator.fullname" . }}
{{- end }}

{{/*
Service account name.
*/}}
{{- define "lsf-operator.serviceAccountName" -}}
{{- default (include "lsf-operator.fullname" .) .Values.serviceAccount.name }}
{{- end }}
