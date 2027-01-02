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
  description = "Azure region where the Virtual Desktop Scaling Plan will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Virtual Desktop Scaling Plan will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Virtual Desktop Scaling Plan will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (wvd_host_pools)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Virtual Desktop Scaling Plan. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the scaling plan (passed through azurecaf_name).
      - time_zone - (Required) Time zone for schedules (e.g. 'W. Europe Standard Time', 'UTC').
      - friendly_name - (Optional) Friendly display name.
      - description - (Optional) Description of the scaling plan.
      - exclusion_tag - (Optional) Tag name used to exclude session hosts from scaling.
      - schedule - (Required) List of scaling schedules (ramp-up, peak, ramp-down, off-peak).
      - host_pool - (Optional) List of host pool associations (hostpool_id or host_pool_key + lz_key, scaling_plan_enabled).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name          = string
    time_zone     = string
    friendly_name = optional(string)
    description   = optional(string)
    exclusion_tag = optional(string)
    schedule = list(object({
      name                                 = string
      days_of_week                         = list(string)
      ramp_up_start_time                   = string
      ramp_up_load_balancing_algorithm     = string
      ramp_up_minimum_hosts_percent        = optional(number)
      ramp_up_capacity_threshold_percent   = optional(number)
      peak_start_time                      = string
      peak_load_balancing_algorithm        = string
      ramp_down_start_time                 = string
      ramp_down_load_balancing_algorithm   = string
      ramp_down_minimum_hosts_percent      = number
      ramp_down_force_logoff_users         = bool
      ramp_down_wait_time_minutes          = number
      ramp_down_notification_message       = string
      ramp_down_capacity_threshold_percent = number
      ramp_down_stop_hosts_when            = string
      off_peak_start_time                  = string
      off_peak_load_balancing_algorithm    = string
    }))
    host_pool = optional(list(object({
      hostpool_id          = optional(string)
      host_pool_key        = optional(string)
      lz_key               = optional(string)
      scaling_plan_enabled = bool
    })), [])
    tags = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = trimspace(var.settings.name) != "" && length(var.settings.schedule) > 0
    error_message = "settings.name and at least one schedule entry are required."
  }
}
