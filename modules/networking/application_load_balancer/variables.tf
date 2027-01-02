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
  description = "Azure region where the Application Load Balancer will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Application Load Balancer will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Application Load Balancer will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (vnets, virtual_subnets, application_gateway_waf_policies)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Application Gateway for Containers (Application Load Balancer) and optional frontends, subnet associations, and WAF security policies. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Application Load Balancer (passed through azurecaf_name).
      - frontends - (Optional) Map of frontends (name, tags).
      - subnet_associations - (Optional) Map of subnet associations (name, subnet_id or vnet_key + subnet_key + lz_key, tags).
      - security_policies - (Optional) Map of WAF security policies (name, web_application_firewall_policy_id or waf_policy_key + lz_key, tags).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name = string
    frontends = optional(map(object({
      name = string
      tags = optional(map(string))
    })), {})
    subnet_associations = optional(map(object({
      name       = string
      subnet_id  = optional(string)
      vnet_key   = optional(string)
      subnet_key = optional(string)
      lz_key     = optional(string)
      tags       = optional(map(string))
    })), {})
    security_policies = optional(map(object({
      name                               = string
      web_application_firewall_policy_id = optional(string)
      waf_policy_key                     = optional(string)
      lz_key                             = optional(string)
      tags                               = optional(map(string))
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
}
