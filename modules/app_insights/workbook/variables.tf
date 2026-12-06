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
    Settings object for the Application Insights workbook. Configuration attributes:
      - name - (Required) The workbook name. It must be a lowercase GUID, for example 11111111-2222-3333-4444-555555555555, and is used verbatim (no CAF naming). Changing this forces a new resource to be created.
      - display_name - (Required) The user-visible name of the workbook.
      - data_json - (Required) The workbook definition as a valid JSON string.
      - resource_group_key - (Optional) The key of the resource group to deploy the resource in.
      - source_id - (Optional) The resource ID, in lowercase, of the resource the workbook is associated with. When omitted the provider default (azure monitor) applies. Changing this forces a new resource to be created.
      - category - (Optional) The workbook category, for example workbook, sentinel or TSG. When omitted the provider default (workbook) applies. Changing this forces a new resource to be created.
      - description - (Optional) A description of the workbook.
      - storage_container_id - (Optional) The ID of the storage container used for bring-your-own-storage. Requires an identity with access to the container.
      - identity - (Optional) A managed identity block: type (Required; UserAssigned, SystemAssigned or "SystemAssigned, UserAssigned"), managed_identity_keys (Optional list of keys in the current landing zone) and remote (Optional map of lz_key => { managed_identity_keys }).
      - tags - (Optional) A mapping of tags to assign to the workbook.
      - timeouts - (Optional) A timeouts object with optional create, read, update and delete duration strings.
      Attributes that are not declared below are silently ignored by Terraform's type conversion.
    DESCRIPTION
  type = object({
    name                 = string
    display_name         = string
    data_json            = string
    resource_group_key   = optional(string)
    source_id            = optional(string)
    category             = optional(string)
    description          = optional(string)
    storage_container_id = optional(string)
    identity = optional(object({
      type                  = string
      managed_identity_keys = optional(list(string))
      remote = optional(map(object({
        managed_identity_keys = list(string)
      })))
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
    condition     = can(regex("^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$", var.settings.name))
    error_message = "settings.name must be a lowercase GUID, for example 11111111-2222-3333-4444-555555555555."
  }
  validation {
    condition     = can(jsondecode(var.settings.data_json))
    error_message = "settings.data_json must be a valid JSON string."
  }
  validation {
    condition     = var.settings.source_id == null ? true : var.settings.source_id == lower(var.settings.source_id)
    error_message = "settings.source_id must be lowercase."
  }
  validation {
    condition     = var.settings.identity == null ? true : contains(["userassigned", "systemassigned", "systemassigned, userassigned"], lower(var.settings.identity.type))
    error_message = "settings.identity.type must be one of: UserAssigned, SystemAssigned, SystemAssigned, UserAssigned."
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
  description = "Remote objects map. remote_objects.managed_identities (landing zone key => key => object with id) resolves identity references."
  type        = any
  default     = {}
}
