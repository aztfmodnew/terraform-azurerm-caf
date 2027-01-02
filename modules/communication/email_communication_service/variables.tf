variable "global_settings" {
  description = "Global settings object for the CAF deployment."
  type        = any
}

variable "client_config" {
  description = "Client configuration object for the current landing zone."
  type        = any
  default     = {}
}

variable "resource_group" {
  description = "Resource group object where the Email Communication Service will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Email Communication Service will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from global_settings and the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (communication_services)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Email Communication Service, Domains, Sender Usernames, and Communication Service domain associations. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Email Communication Service (passed through azurecaf_name).
      - data_location - (Required) Data residency location (e.g. 'Europe', 'United States', 'UK', 'Germany').
      - domains - (Optional) Map of email domains (name — exact domain or 'AzureManagedDomain', domain_management, user_engagement_tracking_enabled, sender_usernames, tags).
      - communication_service_associations - (Optional) Map associating a domain key with a Communication Service (domain_key, communication_service_id or communication_service_key + lz_key).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name          = string
    data_location = string
    domains = optional(map(object({
      name                             = string
      domain_management                = string
      user_engagement_tracking_enabled = optional(bool)
      sender_usernames = optional(map(object({
        name         = string
        display_name = optional(string)
      })), {})
      tags = optional(map(string))
    })), {})
    communication_service_associations = optional(map(object({
      domain_key                = string
      communication_service_id  = optional(string)
      communication_service_key = optional(string)
      lz_key                    = optional(string)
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
    condition     = trimspace(var.settings.name) != "" && trimspace(var.settings.data_location) != ""
    error_message = "settings.name and settings.data_location must not be empty."
  }
}
