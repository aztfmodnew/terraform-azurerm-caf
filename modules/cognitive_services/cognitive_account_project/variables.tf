variable "global_settings" {
  description = "Global CAF settings."
  type        = any
}

variable "client_config" {
  description = "Client and landing-zone configuration."
  type        = any
}

variable "settings" {
  description = <<DESCRIPTION
Settings for azurerm_cognitive_account_project:
- name (Required): Project name. Changing this forces a new resource to be created.
- location (Optional): Azure region name. Falls back to region, then region_key, then the global default region.
- region (Optional): Key of global_settings.regions (or a literal region name) used when location is omitted.
- region_key (Optional): Key of global_settings.regions used when location and region are omitted.
- description (Optional): Project description.
- display_name (Optional): Project display name.
- identity (Optional): Managed identity configuration. The provider requires an identity; defaults to SystemAssigned.
  - type (Optional): SystemAssigned, UserAssigned, or SystemAssigned, UserAssigned. Defaults to SystemAssigned.
  - identity_ids (Optional): Direct user-assigned identity resource IDs. Defaults to [].
  - managed_identity_keys (Optional): Managed identity keys of the current landing zone. Defaults to [].
  - remote (Optional): Map keyed by landing-zone key with managed_identity_keys lists. Defaults to {}.
- tags (Optional): Project tags. Defaults to {}.
- timeouts (Optional): Operation timeouts. Defaults are create 30m, read 5m, update 30m and delete 30m.
- cognitive_account_id, cognitive_account (id, key, lz_key) and cognitive_account_key (Optional): References to the parent
  AI Services account. They are resolved by the root module into the cognitive_account_id input; they are not used by this module.
Attributes that are not declared are silently ignored by Terraform's type conversion.
DESCRIPTION
  type = object({
    name                 = string
    location             = optional(string)
    region               = optional(string)
    region_key           = optional(string)
    description          = optional(string)
    display_name         = optional(string)
    cognitive_account_id = optional(string)
    cognitive_account = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    cognitive_account_key = optional(string)
    identity = optional(object({
      type                  = optional(string, "SystemAssigned")
      identity_ids          = optional(list(string), [])
      managed_identity_keys = optional(list(string), [])
      remote = optional(map(object({
        managed_identity_keys = optional(list(string), [])
      })), {})
    }))
    tags = optional(map(string), {})
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  })

  validation {
    condition     = var.settings.identity == null ? true : contains(["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"], var.settings.identity.type)
    error_message = "identity.type must be SystemAssigned, UserAssigned, or SystemAssigned, UserAssigned."
  }

  validation {
    condition = var.settings.identity == null ? true : (
      !contains(["UserAssigned", "SystemAssigned, UserAssigned"], var.settings.identity.type) ||
      length(var.settings.identity.identity_ids) > 0 ||
      length(var.settings.identity.managed_identity_keys) > 0 ||
      length(flatten([for remote in values(var.settings.identity.remote) : remote.managed_identity_keys])) > 0
    )
    error_message = "A UserAssigned identity requires at least one of identity_ids, managed_identity_keys, or remote managed_identity_keys."
  }
}

variable "cognitive_account_id" {
  description = "ID of an AIServices Cognitive Account with project management enabled."
  type        = string
}

variable "remote_objects" {
  description = "Remote managed identities and other CAF objects."
  type        = any
  default     = {}
}

variable "base_tags" {
  description = "Whether to inherit global and module tags."
  type        = bool
  default     = false
}
