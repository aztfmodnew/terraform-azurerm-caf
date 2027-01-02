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
  description = "Azure region where the Managed HSM will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Managed HSM will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Managed HSM will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (diagnostics)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Key Vault Managed HSM. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Managed HSM (passed through azurecaf_name).
      - sku_name - (Required) SKU name (e.g. Standard_B1).
      - admin_object_ids - (Required) List of Entra ID object IDs for initial Managed HSM administrators.
      - tenant_id - (Optional) Entra ID Tenant ID. Defaults to client_config.tenant_id.
      - purge_protection_enabled - (Optional) Enable purge protection.
      - soft_delete_retention_days - (Optional) Soft delete retention days (7-90).
      - public_network_access_enabled - (Optional) Whether public network access is allowed.
      - security_domain_key_vault_certificate_ids - (Optional) List of Key Vault certificate IDs for security domain quorum.
      - security_domain_quorum - (Optional) Minimum number of shares required to decrypt the security domain.
      - network_acls - (Optional) Network ACLs block (bypass, default_action).
      - diagnostic_profiles - (Optional) Map of CAF diagnostic profiles.
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                                      = string
    sku_name                                  = string
    admin_object_ids                          = list(string)
    tenant_id                                 = optional(string)
    purge_protection_enabled                  = optional(bool)
    soft_delete_retention_days                = optional(number)
    public_network_access_enabled             = optional(bool)
    security_domain_key_vault_certificate_ids = optional(list(string))
    security_domain_quorum                    = optional(number)
    network_acls = optional(object({
      bypass         = string
      default_action = string
    }))
    diagnostic_profiles = optional(any, {})
    tags                = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = trimspace(var.settings.name) != "" && length(var.settings.admin_object_ids) > 0
    error_message = "settings.name and at least one entry in settings.admin_object_ids are required."
  }
}
