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
  description = "Azure region where the AI Foundry Hub will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the AI Foundry Hub will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the AI Foundry Hub will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (managed_identities, keyvaults, storage_accounts, application_insights, azure_container_registries, diagnostics)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure AI Foundry Hub and optional AI Foundry Projects. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the AI Foundry Hub (passed through azurecaf_name).
      - key_vault_id / key_vault_key / key_vault_lz_key - (Required) Backing Key Vault reference.
      - storage_account_id / storage_account_key / storage_account_lz_key - (Required) Backing Storage Account reference.
      - application_insights_id / application_insights_key / application_insights_lz_key - (Optional) Application Insights reference.
      - container_registry_id / container_registry_key / container_registry_lz_key - (Optional) Container Registry reference.
      - description - (Optional) Description of the AI Foundry Hub.
      - friendly_name - (Optional) Friendly display name.
      - high_business_impact_enabled - (Optional) Enable High Business Impact (HBI) data protection.
      - primary_user_assigned_identity - (Optional) Primary user-assigned identity resource ID.
      - public_network_access - (Optional) Public network access setting. Valid values: Enabled, Disabled.
      - identity - (Required) Managed identity configuration (type, identity_ids, managed_identity_keys, remote).
      - encryption - (Optional) Customer-managed key encryption block (key_id, key_vault_id, user_assigned_identity_id).
      - managed_network - (Optional) Managed network isolation block (isolation_mode).
      - projects - (Optional) Map of AI Foundry Projects (name, description, friendly_name, high_business_impact_enabled, primary_user_assigned_identity, identity, tags).
      - diagnostic_profiles - (Optional) Map of CAF diagnostic profiles.
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                           = string
    key_vault_id                   = optional(string)
    key_vault_key                  = optional(string)
    key_vault_lz_key               = optional(string)
    storage_account_id             = optional(string)
    storage_account_key            = optional(string)
    storage_account_lz_key         = optional(string)
    application_insights_id        = optional(string)
    application_insights_key       = optional(string)
    application_insights_lz_key    = optional(string)
    container_registry_id          = optional(string)
    container_registry_key         = optional(string)
    container_registry_lz_key      = optional(string)
    description                    = optional(string)
    friendly_name                  = optional(string)
    high_business_impact_enabled   = optional(bool)
    primary_user_assigned_identity = optional(string)
    public_network_access          = optional(string)
    identity = object({
      type                  = string
      identity_ids          = optional(list(string))
      managed_identity_keys = optional(list(string))
      remote = optional(map(object({
        managed_identity_keys = optional(list(string))
      })))
    })
    encryption = optional(object({
      key_id                    = string
      key_vault_id              = string
      user_assigned_identity_id = optional(string)
    }))
    managed_network = optional(object({
      isolation_mode = optional(string)
    }))
    projects = optional(map(object({
      name                           = string
      description                    = optional(string)
      friendly_name                  = optional(string)
      high_business_impact_enabled   = optional(bool)
      primary_user_assigned_identity = optional(string)
      identity = optional(object({
        type         = string
        identity_ids = optional(list(string))
      }))
      tags = optional(map(string))
    })), {})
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
    condition     = trimspace(var.settings.name) != ""
    error_message = "settings.name must not be empty."
  }

  validation {
    condition     = var.settings.public_network_access == null ? true : contains(["Enabled", "Disabled"], var.settings.public_network_access)
    error_message = "settings.public_network_access must be 'Enabled' or 'Disabled' when specified."
  }
}
