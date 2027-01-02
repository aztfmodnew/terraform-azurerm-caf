variable "recovery_vaults" {
  type    = any
  default = {}
}

variable "automations" {
  type    = any
  default = {}
}

variable "automation_powershell72_module" {
  default = {}
}

variable "automation_schedules" {
  type    = any
  default = {}
}

variable "automation_runbooks" {
  type    = any
  default = {}
}

variable "automation_log_analytics_links" {
  type    = any
  default = {}
}

variable "consumption_budgets" {
  type    = any
  default = {}
}

variable "monitor_action_groups" {
  type    = any
  default = {}
}

variable "monitor_autoscale_settings" {
  type    = any
  default = {}
}

variable "monitoring" {
  type    = any
  default = {}
}

variable "monitor_metric_alert" {
  type    = any
  default = {}
}

variable "monitor_activity_log_alert" {
  type    = any
  default = {}
}

variable "monitor_private_link_scopes" {
  type    = any
  default = {}
}

variable "monitor_data_collection_endpoints" {
  type    = any
  default = {}
}

variable "monitor_data_collection_rules" {
  type    = any
  default = {}
}

variable "monitor_data_collection_rule_associations" {
  type    = any
  default = {}
}

variable "monitor_workspaces" {
  type    = any
  default = {}
}

variable "log_analytics_storage_insights" {
  type    = any
  default = {}
}

variable "management_locks" {
  type    = any
  default = {}
}

variable "shared_image_galleries" {
  type    = any
  default = {}
}

variable "image_definitions" {
  type    = any
  default = {}
}

variable "packer_service_principal" {
  type    = any
  default = {}
}

variable "packer_build" {
  type    = any
  default = {}
}

variable "log_analytics_extensions" {
  type    = any
  default = {}
}
