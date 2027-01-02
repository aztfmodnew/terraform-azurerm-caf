mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "dcr-prom-01"
    }
  }
}

run "dcr_prometheus_and_law_cross_lz" {
  command = plan

  module {
    source = "../modules/monitoring/monitor_data_collection_rule"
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
      name     = "rg-obs"
      location = "westeurope"
    }
    remote_objects = {
      monitor_data_collection_endpoints = {
        local = {
          dce1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Insights/dataCollectionEndpoints/dce1" }
        }
      }
      log_analytics = {
        local = {
          law1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.OperationalInsights/workspaces/law1" }
        }
      }
      monitor_workspaces = {
        local = {
          prom1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Monitor/accounts/prom1" }
        }
      }
      managed_identities = {
        local = {
          mi1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.ManagedIdentity/userAssignedIdentities/mi1" }
        }
      }
    }
    settings = {
      name                         = "prom"
      kind                         = "Linux"
      data_collection_endpoint_key = "dce1"
      data_flow = [
        {
          streams      = ["Microsoft-PrometheusMetrics"]
          destinations = ["prom-dest"]
        },
        {
          streams      = ["Microsoft-Syslog"]
          destinations = ["law-dest"]
        }
      ]
      destinations = {
        log_analytics = [
          {
            name              = "law-dest"
            log_analytics_key = "law1"
          }
        ]
        monitor_account = [
          {
            name                  = "prom-dest"
            monitor_workspace_key = "prom1"
          }
        ]
      }
      data_sources = {
        prometheus_forwarder = [
          {
            name    = "prom-fwd"
            streams = ["Microsoft-PrometheusMetrics"]
          }
        ]
        syslog = [
          {
            name           = "syslog-src"
            streams        = ["Microsoft-Syslog"]
            facility_names = ["daemon", "syslog"]
            log_levels     = ["Warning", "Error", "Critical"]
          }
        ]
      }
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["mi1"]
      }
    }
  }

  assert {
    condition     = azurerm_monitor_data_collection_rule.dcr.data_collection_endpoint_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Insights/dataCollectionEndpoints/dce1"
    error_message = "Expected DCE ID resolved from remote_objects."
  }

  assert {
    condition     = length(azurerm_monitor_data_collection_rule.dcr.data_flow) == 2 && azurerm_monitor_data_collection_rule.dcr.identity[0].type == "UserAssigned"
    error_message = "Expected 2 data flows and UserAssigned identity resolved via managed_identities.tf."
  }
}
