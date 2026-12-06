variable "global_settings" {
  description = "Global settings object (see module README.md)."
  type        = any
}

variable "client_config" {
  description = "Client configuration object (see module README.md)."
  type        = any
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Application Insights API key. Configuration attributes:
      - name - (Required) The name of the API key. Changing this forces a new resource to be created. CAF naming is applied unless name_override is set.
      - name_override - (Optional) An exact physical name to use for the API key. When set, CAF prefixes, suffixes, cleaning and global passthrough settings are not applied.
      - application_insights_id - (Optional) The ID of the Application Insights component. Takes precedence over key-based references. Changing this forces a new resource to be created.
      - application_insights - (Optional) Key-based reference to the Application Insights component: key (Required) and lz_key (Optional, defaults to the current landing zone).
      - application_insights_key - (Optional) Shortcut for application_insights.key in the current landing zone (or application_insights.lz_key when set).
        One of application_insights_id, application_insights or application_insights_key must resolve to a component.
      - read_permissions - (Optional) A set of read permissions. Possible values are agentconfig, aggregate, api, draft, extendqueries and search (case sensitive).
      - write_permissions - (Optional) A set of write permissions. The only possible value is annotations (case sensitive).
        At least one read or write permission must be defined.
      - timeouts - (Optional) A timeouts object with optional create, read and delete duration strings. This resource has no update operation.
      Attributes that are not declared below are silently ignored by Terraform's type conversion.
    DESCRIPTION
  type = object({
    name                    = string
    name_override           = optional(string)
    application_insights_id = optional(string)
    application_insights = optional(object({
      key    = string
      lz_key = optional(string)
    }))
    application_insights_key = optional(string)
    read_permissions         = optional(set(string))
    write_permissions        = optional(set(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  })
  validation {
    condition     = try(var.settings.name_override, null) == null ? true : length(var.settings.name_override) > 0
    error_message = "settings.name_override must not be empty when set."
  }
  validation {
    condition     = var.settings.read_permissions == null ? true : alltrue([for permission in var.settings.read_permissions : contains(["agentconfig", "aggregate", "api", "draft", "extendqueries", "search"], permission)])
    error_message = "settings.read_permissions must only contain: agentconfig, aggregate, api, draft, extendqueries, search."
  }
  validation {
    condition     = var.settings.write_permissions == null ? true : alltrue([for permission in var.settings.write_permissions : contains(["annotations"], permission)])
    error_message = "settings.write_permissions must only contain: annotations."
  }
  validation {
    condition     = length(coalesce(var.settings.read_permissions, [])) + length(coalesce(var.settings.write_permissions, [])) > 0
    error_message = "At least one of settings.read_permissions or settings.write_permissions must define a permission."
  }
}

variable "remote_objects" {
  description = "Remote objects map. remote_objects.application_insights (landing zone key => key => object with id) resolves key-based Application Insights references."
  type        = any
  default     = {}
}
