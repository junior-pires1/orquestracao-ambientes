{{- define "tarefas-api.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Values.appVersion | quote }}
ambiente: {{ .Values.ambiente | quote }}
{{- end }}

{{- define "tarefas-api.selector" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "tarefas-api.image" -}}
{{- if .Values.image.digest -}}
{{ .Values.image.repository }}@{{ .Values.image.digest }}
{{- else -}}
{{ fail "image.digest é obrigatório: o cluster roda o digest publicado pelo pipeline, nunca uma tag móvel" }}
{{- end -}}
{{- end }}
