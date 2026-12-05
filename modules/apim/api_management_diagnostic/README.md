module "caf" {
  source  = "aztfmodnew/caf/azurerm"
  version = "~>4.26.1"
}

# api_management_diagnostic

## Inputs
| Name | Description | Type | Required |
|------|-------------|------|:--------:|
|identifier| The diagnostic identifier for the API Management Service: `applicationinsights` or `azuremonitor`. Changing this forces a new resource to be created.||True|
|api_management|The `api_management` block as defined below.|Block|True|
|resource_group|The `resource_group` block as defined below.|Block|True|
|api_management_logger|The `api_management_logger` block as defined below. Required for `applicationinsights`; omit for the APIM built-in `azuremonitor` logger. Event Hub loggers cannot be attached to diagnostic resources.|Block|False|
|always_log_errors| Always log errors. Send telemetry if there is an erroneous condition, regardless of sampling settings.||False|
|backend_request| A `backend_request` block as defined below.| Block |False|
|backend_response| A `backend_response` block as defined below.| Block |False|
|frontend_request| A `frontend_request` block as defined below.| Block |False|
|frontend_response| A `frontend_response` block as defined below.| Block |False|
|http_correlation_protocol| The HTTP Correlation Protocol to use. Possible values are `None`, `Legacy` or `W3C`.||False|
|log_client_ip| Log client IP address.||False|
|sampling_percentage| Sampling (%). For high traffic APIs, please read this [documentation](https://docs.microsoft.com/azure/api-management/api-management-howto-app-insights#performance-implications-and-log-sampling) to understand performance implications and log sampling. Valid values are between `0.0` and `100.0`.||False|
|verbosity| Logging verbosity. Possible values are `verbose`, `information` or `error`.||False|
|operation_name_format| The format of the Operation Name for Application Insights telemetries. Possible values are `Name`, and `Url`. Omitted for non-`applicationinsights` identifiers.||False|

## Blocks
| Block | Argument | Description | Required |
|-------|----------|-------------|----------|
|api_management| key | Key for  api_management||| Required if  |
|api_management| lz_key |Landing Zone Key in wich the api_management is located|||True|
|api_management| name | The name of the api_management |||True|
|resource_group| key | Key for  resource_group||| Required if  |
|resource_group| lz_key |Landing Zone Key in wich the resource_group is located|||True|
|resource_group| name | The name of the resource_group |||True|
|api_management_logger| key | Key for  api_management_logger||| Required if  |
|api_management_logger| lz_key |Landing Zone Key in wich the api_management_logger is located|||True|
|api_management_logger| id | The id of the api_management_logger |||True|
|backend_request|body_bytes| Number of payload bytes to log (up to 8192).|||False|
|backend_request|headers_to_log| Specifies a list of headers to log.|||False|
|backend_response|body_bytes| Number of payload bytes to log (up to 8192).|||False|
|backend_response|headers_to_log| Specifies a list of headers to log.|||False|
|frontend_request|body_bytes| Number of payload bytes to log (up to 8192).|||False|
|frontend_request|headers_to_log| Specifies a list of headers to log.|||False|
|frontend_response|body_bytes| Number of payload bytes to log (up to 8192).|||False|
|frontend_response|headers_to_log| Specifies a list of headers to log.|||False|

## Outputs
| Name | Description |
|------|-------------|
|id|The ID of the API Management Diagnostic.|||

## Migration notes

The settings contract is stricter than in earlier releases. Review existing configurations before upgrading:

- `identifier` accepts `applicationinsights` or `azuremonitor`. Earlier documentation listed only `applicationinsights`.
- The logger must match the identifier, otherwise the plan fails with a precondition error instead of failing later at apply time:
  - `azuremonitor` requires the APIM built-in `/loggers/azuremonitor` logger. Omit `api_management_logger` and the root module derives this ID. Any other logger (for example an Event Hub logger or a custom logger ID) is rejected.
  - `applicationinsights` requires an Application Insights logger and must not use `/loggers/azuremonitor`.
- Event Hub loggers are consumed by the `log-to-eventhub` policy, not by diagnostic resources. A configuration that attached an Event Hub logger to an `azuremonitor` diagnostic must remove `api_management_logger` (see `examples/apim/155-ai-gateway-observability`).
- `operation_name_format` is sent only for `applicationinsights`. It is ignored (not sent to the provider) for `azuremonitor`, and the module no longer applies a default, so the provider default is used when it is omitted.
- `metrics_enabled` is supported only for `applicationinsights` and is rejected for other identifiers.
