variable "global_settings" {
  description = "Global settings object (see module README.md)"
  type        = any
}
variable "client_config" {
  description = "Client configuration object (see module README.md)."
  type        = any
}
variable "location" {
  description = "(Required) Specifies the supported Azure location where to create the resource. Changing this forces a new resource to be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the existing resource group to deploy the virtual machine"
  type        = string
}
variable "resource_group" {
  description = "Resource group object to deploy the Azure resource"
  type        = any
}
variable "identity" {
  default = null
}

variable "settings" {
  description = "The settings for the Azure resource."
  type        = any
}

variable "private_endpoints" {
  default = {}
}

variable "private_dns" {
  default = {}
}

variable "base_tags" {
  description = "Base tags for the resource to be inherited from the resource group."
  type        = bool
}
variable "vnets" {
  default = {}
}
variable "virtual_subnets" {
  description = "Map of virtual_subnets objects"
  default     = {}
  nullable    = false
}
variable "diagnostics" {
  description = "Diagnostics configuration object (log_analytics, storage_accounts, event_hub_namespaces)"
  default     = {}
}
variable "managed_identities" {
  description = "Combined managed_identities objects for resolving UserAssigned identity keys"
  default     = {}
}
