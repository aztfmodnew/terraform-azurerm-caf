mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "log-ext-01"
    }
  }
}

run "log_analytics_extensions_plan" {
  command = plan

  module {
    source = "../modules/log_analytics/log_analytics_extensions"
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
      log_analytics = {
        local = {
          law1 = {
            id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.OperationalInsights/workspaces/law1"
            name = "law1"
          }
        }
      }
      storage_accounts = {
        local = {
          st1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Storage/storageAccounts/st1" }
        }
      }
    }
    settings = {
      log_analytics_key = "law1"
      data_export_rules = {
        export1 = {
          name                    = "export1"
          destination_resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Storage/storageAccounts/st1"
          table_names             = ["Heartbeat"]
          enabled                 = true
        }
      }
      linked_storage_accounts = {
        custom_logs = {
          data_source_type     = "CustomLogs"
          storage_account_keys = ["st1"]
        }
      }
      query_packs = {
        qp1 = { name = "platform" }
      }
      query_pack_queries = {
        q1 = {
          query_pack_key = "qp1"
          display_name   = "Errors last hour"
          body           = "AppExceptions | where TimeGenerated > ago(1h)"
        }
      }
      saved_searches = {
        s1 = {
          name         = "heartbeat"
          category     = "Platform"
          display_name = "Heartbeat check"
          query        = "Heartbeat | summarize count() by Computer"
        }
      }
      workspace_tables = {
        security_event = {
          name                    = "SecurityEvent"
          plan                    = "Analytics"
          retention_in_days       = 90
          total_retention_in_days = 365
        }
      }
    }
  }

  assert {
    condition     = length(azurerm_log_analytics_data_export_rule.export_rule) == 1 && length(azurerm_log_analytics_query_pack.query_pack) == 1 && length(azurerm_log_analytics_workspace_table.table) == 1
    error_message = "Expected Data Export Rule, Query Pack, and Workspace Table configured."
  }
}
