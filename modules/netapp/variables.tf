variable "global_settings" {}
variable "client_config" {
  description = "Client configuration object (see module README.md)."
  type        = any
}
variable "settings" {
  description = "The settings for the Azure resource."
  type        = any
}
variable "resource_group_name" {}
variable "location" {}
variable "base_tags" {
  default = {}
}
variable "vnets" {}
variable "managed_identities" {
  description = "Combined managed_identities objects for resolving UserAssigned identity keys"
  default     = {}
}
variable "proximity_placement_groups" {
  description = "Combined proximity_placement_groups objects for SAP HANA volume groups"
  default     = {}
}
