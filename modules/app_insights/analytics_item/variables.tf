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
    Settings object for the Application Insights analytics item. Configuration attributes:
      - name - (Required) The name of the analytics item. Changing this forces a new resource to be created. CAF naming is applied unless name_override is set.
      - name_override - (Optional) An exact physical name to use for the analytics item. When set, CAF prefixes, suffixes, cleaning and global passthrough settings are not applied.
      - application_insights_id - (Optional) The ID of the Application Insights component. Takes precedence over key-based references. Changing this forces a new resource to be created.
      - application_insights - (Optional) Key-based reference to the Application Insights component: key (Required) and lz_key (Optional, defaults to the current landing zone).
      - application_insights_key - (Optional) Shortcut for application_insights.key in the current landing zone (or application_insights.lz_key when set).
        One of application_insights_id, application_insights or application_insights_key must resolve to a component.
      - type - (Required) The type of the analytics item. Possible values are query, function, folder and recent.
      - scope - (Required) The scope of the analytics item. Possible values are shared and user. Must be shared when type is function.
      - content - (Required) The content of the analytics item, for example the query text.
      - function_alias - (Optional) The alias of the function. Required when type is function.
      - timeouts - (Optional) A timeouts object with optional create, read, update and delete duration strings.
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
    type                     = string
    scope                    = string
    content                  = string
    function_alias           = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })
  validation {
    condition     = try(var.settings.name_override, null) == null ? true : length(var.settings.name_override) > 0
    error_message = "settings.name_override must not be empty when set."
  }
  validation {
    condition     = contains(["query", "function", "folder", "recent"], var.settings.type)
    error_message = "settings.type must be one of: query, function, folder, recent."
  }
  validation {
    condition     = contains(["shared", "user"], var.settings.scope)
    error_message = "settings.scope must be one of: shared, user."
  }
  validation {
    condition     = var.settings.type != "function" || var.settings.function_alias != null
    error_message = "settings.function_alias is required when settings.type is function."
  }
  validation {
    condition     = var.settings.type != "function" || var.settings.scope == "shared"
    error_message = "settings.scope must be shared when settings.type is function."
  }
}

variable "remote_objects" {
  description = "Remote objects map. remote_objects.application_insights (landing zone key => key => object with id) resolves key-based Application Insights references."
  type        = any
  default     = {}
}
