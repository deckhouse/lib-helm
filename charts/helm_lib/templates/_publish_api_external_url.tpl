{{- /* Usage: {{ include "helm_lib_publish_api_external_url" . }} */ -}}
{{- /*Returns the external Kubernetes API URL from `global.discovery.publishAPI.externalURL`, including the configured scheme and port.*/ -}}
{{- /*If the URL is missing (DKP before 1.79), uses the module URI scheme and the public domain for `api`.*/ -}}
{{- define "helm_lib_publish_api_external_url" -}}
  {{- $context := . -}} {{- /*Template context with `.Values` and `.Chart`.*/ -}}
  {{- with dig "discovery" "publishAPI" "externalURL" "" $context.Values.global -}}
    {{- . -}}
  {{- else -}}
    {{- printf "%s://%s" (include "helm_lib_module_uri_scheme" $context) (include "helm_lib_module_public_domain" (list $context "api")) -}}
  {{- end -}}
{{- end -}}
