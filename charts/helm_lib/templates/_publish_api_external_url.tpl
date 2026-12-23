{{- /* Usage: {{ include "helm_lib_publish_api_external_url" . }} */ -}}
{{- /*Returns the external Kubernetes API URL from `global.discovery.publishAPI.externalURL`, including the configured scheme and port.*/ -}}
{{- /*For compatibility with DKP before 1.79, a missing or empty URL falls back to the module URI scheme and the public domain for `api`.*/ -}}
{{- /*The helper returns a URL even when API publishing is disabled.*/ -}}
{{- define "helm_lib_publish_api_external_url" -}}
  {{- $context := . -}} {{- /*Template context with `.Values` and `.Chart`.*/ -}}
  {{- with dig "discovery" "publishAPI" "externalURL" "" $context.Values.global -}}
    {{- . -}}
  {{- else -}}
    {{- printf "%s://%s" (include "helm_lib_module_uri_scheme" $context) (include "helm_lib_module_public_domain" (list $context "api")) -}}
  {{- end -}}
{{- end -}}
