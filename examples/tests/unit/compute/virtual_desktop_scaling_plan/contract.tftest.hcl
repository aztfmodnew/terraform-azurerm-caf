mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "vdscaling-office-01"
    }
  }
}

run "avd_scaling_plan_plan" {
  command = plan

  module {
    source = "../modules/compute/virtual_desktop_scaling_plan"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    client_config = { landingzone_key = "local" }
    resource_group = {
      name     = "rg-avd"
      location = "westeurope"
    }
    remote_objects = {
      wvd_host_pools = {
        local = {
          hp1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-avd/providers/Microsoft.DesktopVirtualization/hostPools/hp1" }
        }
      }
    }
    settings = {
      name      = "office"
      time_zone = "W. Europe Standard Time"
      schedule = [
        {
          name                                 = "weekdays"
          days_of_week                         = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"]
          ramp_up_start_time                   = "07:00"
          ramp_up_load_balancing_algorithm     = "BreadthFirst"
          ramp_up_minimum_hosts_percent        = 20
          ramp_up_capacity_threshold_percent   = 60
          peak_start_time                      = "09:00"
          peak_load_balancing_algorithm        = "BreadthFirst"
          ramp_down_start_time                 = "18:00"
          ramp_down_load_balancing_algorithm   = "DepthFirst"
          ramp_down_minimum_hosts_percent      = 10
          ramp_down_force_logoff_users         = false
          ramp_down_wait_time_minutes          = 30
          ramp_down_notification_message       = "Session host shutting down soon."
          ramp_down_capacity_threshold_percent = 50
          ramp_down_stop_hosts_when            = "ZeroSessions"
          off_peak_start_time                  = "21:00"
          off_peak_load_balancing_algorithm    = "DepthFirst"
        }
      ]
      host_pool = [
        {
          host_pool_key        = "hp1"
          scaling_plan_enabled = true
        }
      ]
    }
  }

  assert {
    condition     = azurecaf_name.scaling_plan.resource_type == "azurerm_virtual_desktop_scaling_plan" && length(azurerm_virtual_desktop_scaling_plan.scaling_plan.schedule) == 1
    error_message = "Expected AVD scaling plan with 1 weekday schedule."
  }
}
