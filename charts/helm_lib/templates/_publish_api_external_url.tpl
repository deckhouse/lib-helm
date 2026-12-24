{{- /* Usage: {{ include "helm_lib_publish_api_external_url" . }} */ -}}
{{- /*Returns the external Kubernetes API URL from `global.discovery.publishAPI.externalURL`, including the configured scheme and port.*/ -}}
{{- /*If the URL is missing or empty, uses `global.modules.https.mode` and the public domain for `api` for compatibility with DKP before 1.79.*/ -}}
{{- /*Returns an empty string if neither the URL nor `global.modules.publicDomainTemplate` is set. A non-empty result does not imply API publishing is enabled.*/ -}}
{{- define "helm_lib_publish_api_external_url" -}}
  {{- $context := . -}} {{- /*Template context with `.Values` and `.Chart`.*/ -}}
  {{- $global := $context.Values.global | default dict -}}
  {{- $url := dig "discovery" "publishAPI" "externalURL" "" $global -}}
  {{- if $url -}}
    {{- $url -}}
  {{- else if dig "modules" "publicDomainTemplate" "" $global -}}
    {{- /* The calling module's HTTPS settings do not apply to the API endpoint. */ -}}
    {{- $globalContext := dict "Chart" $context.Chart "Values" (pick $context.Values "global") -}}
    {{- printf "%s://%s" (include "helm_lib_module_uri_scheme" $globalContext) (include "helm_lib_module_public_domain" (list $context "api")) -}}
  {{- end -}}
{{- end -}}
