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
  description = "Azure region where the Event Grid Namespace will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Event Grid Namespace will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Event Grid Namespace will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (managed_identities, diagnostics)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Event Grid Namespace and optional Namespace Topics. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Event Grid Namespace (passed through azurecaf_name).
      - sku - (Optional) SKU of the namespace. Valid values: Standard.
      - capacity - (Optional) Throughput capacity units (1-40).
      - public_network_access - (Optional) Public network access setting. Valid values: Enabled, Disabled.
      - identity - (Optional) Managed identity configuration (type, identity_ids, managed_identity_keys, remote).
      - inbound_ip_rule - (Optional) List of inbound IP firewall rules (ip_mask, action).
      - topic_spaces_configuration - (Optional) MQTT broker topic spaces configuration.
      - topics - (Optional) Map of Event Grid Namespace Topics (name, event_retention_in_days).
      - diagnostic_profiles - (Optional) Map of CAF diagnostic profiles.
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                  = string
    sku                   = optional(string)
    capacity              = optional(number)
    public_network_access = optional(string)
    identity = optional(object({
      type                  = string
      identity_ids          = optional(list(string))
      managed_identity_keys = optional(list(string))
      remote = optional(map(object({
        managed_identity_keys = optional(list(string))
      })))
    }))
    inbound_ip_rule = optional(list(object({
      ip_mask = string
      action  = optional(string)
    })), [])
    topic_spaces_configuration = optional(list(object({
      alternative_authentication_name_source          = optional(list(string))
      maximum_client_sessions_per_authentication_name = optional(number)
      maximum_session_expiry_in_hours                 = optional(number)
      route_topic_id                                  = optional(string)
      dynamic_routing_enrichment = optional(list(object({
        key   = string
        value = string
      })), [])
      static_routing_enrichment = optional(list(object({
        key   = string
        value = string
      })), [])
    })), [])
    topics = optional(map(object({
      name                    = string
      event_retention_in_days = optional(number)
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

  validation {
    condition = var.settings.public_network_access != "Disabled" ? true : alltrue([
      for tsc in var.settings.topic_spaces_configuration : tsc.route_topic_id == null
    ])
    error_message = "topic_spaces_configuration.route_topic_id cannot be used when public_network_access is 'Disabled'."
  }
}

variable "private_endpoints" {
  description = "Map of private endpoints to attach to the Event Grid Namespace."
  type        = any
  default     = {}
}

variable "vnets" {
  description = "Combined VNets map for private endpoint subnet resolution."
  type        = any
  default     = {}
}

variable "virtual_subnets" {
  description = "Combined virtual subnets map for private endpoint subnet resolution."
  type        = any
  default     = {}
}

variable "private_dns" {
  description = "Combined private DNS zones map for private endpoint DNS integration."
  type        = any
  default     = {}
}
