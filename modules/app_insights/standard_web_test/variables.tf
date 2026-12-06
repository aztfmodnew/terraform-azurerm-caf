variable "name" {
  description = "(Required) Specifies the name of the Application Insights WebTest. Changing this forces a new resource to be created."
  type        = string
}

variable "location" {
  description = "(Required) Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created. It needs to correlate with location of parent resource (azurerm_application_insights)."
  type        = string
}

variable "resource_group_name" {
  description = "(Optional) The name of the resource group in which to create the Application Insights WebTest. Changing this forces a new resource. Required unless the deprecated `resource_group_id` is provided."
  type        = string
  default     = null
}

variable "resource_group_id" {
  description = "(Deprecated) The ID of the resource group in which to create the Application Insights WebTest. Use `resource_group_name` instead; when only this input is set, the resource group name is derived from it."
  type        = string
  default     = null
}

variable "application_insights_id" {
  description = "(Required) The ID of the Application Insights component on which the WebTest operates. Changing this forces a new resource to be created."
  type        = string
}

variable "global_settings" {
  description = "Global settings object when the resource is deploye in landing zones context."
  default     = null
  type        = any
}

variable "base_tags" {
  description = "Base tags for the resource to be inherited from the resource group."
  type        = map(any)
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
Settings for a Standard WebTest (`azurerm_application_insights_standard_web_test`).

Required:
  - request_url - (string) Absolute URL the test calls. Maps to `Request.RequestUrl`.
  - geo_locations - (list(string)) Azure test location ids (for example
    `emea-nl-ams-azr`). Each entry becomes a `Locations[*].Id` entry.

Optional:
  - description - (string) Free-form description. Defaults to `""`.
  - enabled - (bool) Whether the test runs. Defaults to `true`.
  - frequency - (number) Seconds between runs. Standard WebTests accept only
    `300`, `600` and `900`. Defaults to `300`.
  - timeout - (number) Seconds before a single run is considered failed.
    Defaults to `30`.
  - retry_enabled - (bool) Retry once on failure before alerting. Defaults to `true`.
  - request_headers - (list(object)) Request headers, each with a `key` (the
    header name) and a `value`. Defaults to null (no headers).
  - http_verb - (string) HTTP verb sent by the test: `GET`, `POST`, `PUT`,
    `PATCH`, `DELETE`, `HEAD` or `OPTIONS`. Defaults to `GET`.
  - request_body - (string) Request body. The provider base64 encodes it when
    it is not already base64 encoded. Defaults to null.
  - follow_redirects - (bool) Follow HTTP redirects. Defaults to `false`, the
    effective behavior of the previous AzAPI implementation (the provider's own
    default is `true`).
  - parse_dependent_requests - (bool) Also load dependent requests such as
    images and scripts. Defaults to `false`.
  - expected_http_status_code - (number) Status code treated as success; `0`
    means any response code below 400. Defaults to `200`. Ignored when
    `ignore_http_status_code` is `true`.
  - ignore_http_status_code - (bool) Ignore the returned status code entirely.
    Defaults to null, which lets the provider apply its default (`false`).
  - content_validation - (object) Response body check. The attribute names are
    kept in the legacy PascalCase form:
      - ContentMatch - (string, required) Text that must be present or absent.
      - IgnoreCase - (bool) Case-insensitive match. Defaults to null.
      - PassIfTextFound - (bool) `true` passes when the text is found, `false`
        passes when it is absent. Defaults to null.
  - ssl_check_enabled - (bool) Validate the TLS certificate. Defaults to `false`.
  - ssl_cert_remaining_lifetime_check - (number) Fail when the certificate
    expires in fewer than this many days. Requires `ssl_check_enabled = true`
    and a value between 1 and 365. Defaults to null.
  - configuration - (object) Deprecated and ignored. It was sent as the raw
    `Configuration.WebTest` document by the previous AzAPI implementation, which
    the native resource does not support; a warning is reported when it is set:
      - web_test - (string) Ignored XML WebTest document.
  - tags - (map(string)) Additional resource tags merged over the inherited tags.
  - timeouts - (object) Terraform CRUD timeouts (`create`, `read`, `update`,
    `delete`). Defaults to null, which uses the provider defaults.
DESCRIPTION
  type = object({
    request_url   = string
    geo_locations = list(string)
    description   = optional(string, "")
    enabled       = optional(bool, true)
    frequency     = optional(number, 300)
    timeout       = optional(number, 30)
    retry_enabled = optional(bool, true)
    request_headers = optional(list(object({
      key   = string
      value = string
    })))
    http_verb                 = optional(string, "GET")
    request_body              = optional(string)
    follow_redirects          = optional(bool, false)
    parse_dependent_requests  = optional(bool, false)
    expected_http_status_code = optional(number, 200)
    ignore_http_status_code   = optional(bool)
    content_validation = optional(object({
      ContentMatch    = string
      IgnoreCase      = optional(bool)
      PassIfTextFound = optional(bool)
    }))
    ssl_check_enabled                 = optional(bool, false)
    ssl_cert_remaining_lifetime_check = optional(number)
    configuration = optional(object({
      web_test = optional(string)
    }))
    tags = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = contains([300, 600, 900], var.settings.frequency)
    error_message = "Standard WebTest frequency must be 300, 600 or 900 seconds."
  }

  validation {
    condition     = var.settings.ssl_cert_remaining_lifetime_check == null ? true : var.settings.ssl_check_enabled && var.settings.ssl_cert_remaining_lifetime_check >= 1 && var.settings.ssl_cert_remaining_lifetime_check <= 365
    error_message = "Certificate lifetime checks require SSL checking and a number of days between 1 and 365."
  }

  validation {
    condition     = contains(["GET", "POST", "PUT", "PATCH", "DELETE", "HEAD", "OPTIONS"], var.settings.http_verb)
    error_message = "http_verb must be one of GET, POST, PUT, PATCH, DELETE, HEAD or OPTIONS."
  }
}