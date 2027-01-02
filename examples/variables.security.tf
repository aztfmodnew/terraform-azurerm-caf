variable "dynamic_keyvault_certificates" {
  type    = any
  default = {}
}

variable "keyvault_certificate_issuers" {
  type    = any
  default = {}
}

variable "keyvault_keys" {
  type    = any
  default = {}
}

variable "keyvault_certificate_requests" {
  type    = any
  default = {}
}

variable "keyvault_certificates" {
  type    = any
  default = {}
}

variable "disk_encryption_sets" {
  type    = any
  default = {}
}

variable "lighthouse_definitions" {
  type    = any
  default = {}
}

variable "sentinel" {
  type    = any
  default = {}
}

variable "sentinel_automation_rules" {
  type    = any
  default = {}
}

variable "sentinel_watchlists" {
  type    = any
  default = {}
}

variable "sentinel_watchlist_items" {
  type    = any
  default = {}
}

variable "sentinel_ar_fusions" {
  type    = any
  default = {}
}

variable "sentinel_ar_ml_behavior_analytics" {
  type    = any
  default = {}
}

variable "sentinel_ar_ms_security_incidents" {
  type    = any
  default = {}
}

variable "sentinel_ar_scheduled" {
  type    = any
  default = {}
}

variable "sentinel_dc_aad" {
  type    = any
  default = {}
}

variable "sentinel_dc_app_security" {
  type    = any
  default = {}
}

variable "sentinel_dc_aws" {
  type    = any
  default = {}
}

variable "sentinel_dc_azure_threat_protection" {
  type    = any
  default = {}
}

variable "sentinel_dc_ms_threat_protection" {
  type    = any
  default = {}
}

variable "sentinel_dc_office_365" {
  type    = any
  default = {}
}

variable "sentinel_dc_security_center" {
  type    = any
  default = {}
}

variable "sentinel_dc_threat_intelligence" {
  type    = any
  default = {}
}

variable "keyvault_managed_hsms" {
  type    = any
  default = {}
}
