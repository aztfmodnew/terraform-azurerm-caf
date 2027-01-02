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
  description = "Azure region where the IPAM Pool will be created."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Optional resource group object used for default location and inherited tags."
  type        = any
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (network_managers)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Virtual Network Manager IPAM Pool and optional Static CIDRs. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the IPAM Pool (passed through azurecaf_name).
      - address_prefixes - (Required) List of IPv4/IPv6 CIDR address prefixes for the pool.
      - network_manager_id - (Optional) Direct ID of the Azure Virtual Network Manager.
      - network_manager_key - (Optional) CAF key in remote_objects.network_managers.
      - network_manager_lz_key / lz_key - (Optional) Landing zone key for cross-LZ lookup.
      - display_name - (Optional) Display name of the IPAM Pool.
      - description - (Optional) Description of the IPAM Pool.
      - parent_pool_name - (Optional) Name of the parent IPAM Pool for hierarchical allocation.
      - static_cidrs - (Optional) Map of static CIDR reservations (name, address_prefixes, number_of_ip_addresses_to_allocate).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                   = string
    address_prefixes       = list(string)
    network_manager_id     = optional(string)
    network_manager_key    = optional(string)
    network_manager_lz_key = optional(string)
    network_manager = optional(object({
      key    = string
      lz_key = optional(string)
    }))
    lz_key           = optional(string)
    display_name     = optional(string)
    description      = optional(string)
    parent_pool_name = optional(string)
    static_cidrs = optional(map(object({
      name                               = string
      address_prefixes                   = optional(list(string))
      number_of_ip_addresses_to_allocate = optional(string)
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

  validation {
    condition     = length(var.settings.address_prefixes) > 0
    error_message = "settings.address_prefixes must contain at least one CIDR prefix."
  }

  validation {
    condition     = var.settings.network_manager_id != null || var.settings.network_manager_key != null || var.settings.network_manager != null
    error_message = "One of settings.network_manager_id, settings.network_manager_key, or settings.network_manager must be provided."
  }
}
