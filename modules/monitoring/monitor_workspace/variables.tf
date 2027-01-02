variable "global_settings" {
  description = "Global settings object for the CAF deployment."
  type        = any
}

variable "client_config" {
  description = "Client configuration object for the current landing zone."
  type        = any
  default     = {}
}

variable "location" {
  description = "Azure region where the Azure Monitor Workspace will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Azure Monitor Workspace will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Azure Monitor Workspace will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Monitor Workspace (Managed Prometheus). Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Azure Monitor Workspace (passed through azurecaf_name).
      - public_network_access_enabled - (Optional) Whether public network access is allowed for the Azure Monitor Workspace.
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                          = string
    public_network_access_enabled = optional(bool)
    tags                          = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = trimspace(var.settings.name) != ""
    error_message = "settings.name must not be empty."
  }
}
