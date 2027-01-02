resource "azurerm_virtual_desktop_scaling_plan" "scaling_plan" {
  name                = azurecaf_name.scaling_plan.result
  location            = local.location
  resource_group_name = local.resource_group_name
  time_zone           = var.settings.time_zone
  friendly_name       = var.settings.friendly_name
  description         = var.settings.description
  exclusion_tag       = var.settings.exclusion_tag
  tags                = local.tags

  dynamic "schedule" {
    for_each = var.settings.schedule
    content {
      name                                 = schedule.value.name
      days_of_week                         = schedule.value.days_of_week
      ramp_up_start_time                   = schedule.value.ramp_up_start_time
      ramp_up_load_balancing_algorithm     = schedule.value.ramp_up_load_balancing_algorithm
      ramp_up_minimum_hosts_percent        = schedule.value.ramp_up_minimum_hosts_percent
      ramp_up_capacity_threshold_percent   = schedule.value.ramp_up_capacity_threshold_percent
      peak_start_time                      = schedule.value.peak_start_time
      peak_load_balancing_algorithm        = schedule.value.peak_load_balancing_algorithm
      ramp_down_start_time                 = schedule.value.ramp_down_start_time
      ramp_down_load_balancing_algorithm   = schedule.value.ramp_down_load_balancing_algorithm
      ramp_down_minimum_hosts_percent      = schedule.value.ramp_down_minimum_hosts_percent
      ramp_down_force_logoff_users         = schedule.value.ramp_down_force_logoff_users
      ramp_down_wait_time_minutes          = schedule.value.ramp_down_wait_time_minutes
      ramp_down_notification_message       = schedule.value.ramp_down_notification_message
      ramp_down_capacity_threshold_percent = schedule.value.ramp_down_capacity_threshold_percent
      ramp_down_stop_hosts_when            = schedule.value.ramp_down_stop_hosts_when
      off_peak_start_time                  = schedule.value.off_peak_start_time
      off_peak_load_balancing_algorithm    = schedule.value.off_peak_load_balancing_algorithm
    }
  }

  dynamic "host_pool" {
    for_each = var.settings.host_pool
    content {
      hostpool_id = coalesce(
        host_pool.value.hostpool_id,
        try(var.remote_objects.wvd_host_pools[coalesce(host_pool.value.lz_key, try(var.client_config.landingzone_key, null))][host_pool.value.host_pool_key].id, null)
      )
      scaling_plan_enabled = host_pool.value.scaling_plan_enabled
    }
  }

  dynamic "timeouts" {
    for_each = var.settings.timeouts == null ? [] : [var.settings.timeouts]
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}
