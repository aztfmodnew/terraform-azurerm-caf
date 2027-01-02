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
  description = "Azure region where the Data Protection Resource Guard will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Data Protection Resource Guard will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Data Protection Resource Guard will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from global_settings and the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (backup_vaults)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Data Protection Resource Guard and optional Backup Vault associations. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Resource Guard (passed through azurecaf_name).
      - vault_critical_operation_exclusion_list - (Optional) List of critical operations excluded from Multi-User Authorization (MUA).
      - vault_associations - (Optional) Map of Backup Vaults to associate with this Resource Guard (data_protection_backup_vault_id or backup_vault_key + lz_key).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                                    = string
    vault_critical_operation_exclusion_list = optional(list(string))
    vault_associations = optional(map(object({
      data_protection_backup_vault_id = optional(string)
      backup_vault_key                = optional(string)
      lz_key                          = optional(string)
    })), {})
    tags = optional(map(string))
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
