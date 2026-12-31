variable "global_settings" {
  description = "Global settings object for CAF naming."
  type        = any
}
variable "settings" {
  description = "Configuration object for azurerm_netapp_snapshot_policy."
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
variable "tags" {
  description = "Merged tags for the snapshot policy."
  type        = map(string)
  default     = {}
}
