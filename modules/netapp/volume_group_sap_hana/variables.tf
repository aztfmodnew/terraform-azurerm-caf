variable "global_settings" {
  description = "Global settings object for CAF naming."
  type        = any
}
variable "client_config" {
  description = "Client configuration object for landing zone lookups."
  type        = any
}
variable "settings" {
  description = "Configuration object for azurerm_netapp_volume_group_sap_hana."
  type        = any
}
variable "account_name" {
  description = "Name of the parent NetApp Account."
  type        = string
}
variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}
variable "location" {
  description = "Azure region."
  type        = string
}
variable "pools" {
  description = "Map of capacity pools created in the parent NetApp Account."
  type        = any
  default     = {}
}
variable "snapshot_policies" {
  description = "Map of snapshot policies created in the parent NetApp Account."
  type        = any
  default     = {}
}
variable "vnets" {
  description = "Combined vnets objects for resolving subnet_id."
  type        = any
  default     = {}
}
variable "proximity_placement_groups" {
  description = "Combined proximity_placement_groups objects for resolving proximity_placement_group_id."
  type        = any
  default     = {}
}
variable "base_tags" {
  description = "Base tags inherited from the parent NetApp Account."
  type        = map(string)
  default     = {}
}
