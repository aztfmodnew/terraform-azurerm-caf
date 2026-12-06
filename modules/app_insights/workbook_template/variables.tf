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
    Settings object for the Application Insights workbook template. Configuration attributes:
      - name - (Required) The name of the workbook template, 1 to 80 characters. Changing this forces a new resource to be created. CAF naming is applied unless name_override is set.
      - name_override - (Optional) An exact physical name to use for the workbook template (1 to 80 characters). When set, CAF prefixes, suffixes, cleaning and global passthrough settings are not applied.
      - resource_group_key - (Optional) The key of the resource group to deploy the resource in.
      - template_data - (Required) The workbook template definition as a valid JSON string.
      - galleries - (Required) A list with at least one gallery. Each gallery supports name (Required), category (Required), order (Optional, provider default 0), resource_type (Optional, provider default Azure Monitor) and type (Optional, provider default workbook).
      - author - (Optional) The author of the template.
      - localized - (Optional) The localized template data, as a string.
      - priority - (Optional) The priority of the template. When omitted the provider default (0) applies.
      - tags - (Optional) A mapping of tags to assign to the workbook template.
      - timeouts - (Optional) A timeouts object with optional create, read, update and delete duration strings.
      Attributes that are not declared below are silently ignored by Terraform's type conversion.
    DESCRIPTION
  type = object({
    name               = string
    name_override      = optional(string)
    resource_group_key = optional(string)
    template_data      = string
    galleries = list(object({
      name          = string
      category      = string
      order         = optional(number)
      resource_type = optional(string)
      type          = optional(string)
    }))
    author    = optional(string)
    localized = optional(string)
    priority  = optional(number)
    tags      = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })
  validation {
    condition     = length(var.settings.name) >= 1 && length(var.settings.name) <= 80
    error_message = "settings.name must be 1 to 80 characters."
  }
  validation {
    condition     = try(var.settings.name_override, null) == null ? true : length(var.settings.name_override) >= 1 && length(var.settings.name_override) <= 80
    error_message = "settings.name_override must be 1 to 80 characters when set."
  }
  validation {
    condition     = can(jsondecode(var.settings.template_data))
    error_message = "settings.template_data must be a valid JSON string."
  }
  validation {
    condition     = length(var.settings.galleries) >= 1
    error_message = "settings.galleries must define at least one gallery."
  }
}

variable "location" {
  description = "Location override for the resource (defaults to resource group location)."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Optional resource group name override."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object for deployment (expects name, location, tags)."
  type        = any
}

variable "base_tags" {
  description = "Whether to merge base tags (global + resource group) with resource tags."
  type        = bool
  default     = true
}

variable "remote_objects" {
  description = "Remote objects map. Not used by this resource; kept for the standard module interface."
  type        = any
  default     = {}
}
