mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "dp-ext-01"
    }
  }
}

run "backup_extensions_aks_and_postgres_plan" {
  command = plan

  module {
    source = "../modules/data_protection/backup_extensions"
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
      name     = "rg-bkp"
      location = "westeurope"
    }
    remote_objects = {
      backup_vaults = {
        local = {
          bv1 = {
            id                  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-bkp/providers/Microsoft.DataProtection/backupVaults/bv1"
            name                = "bv1"
            resource_group_name = "rg-bkp"
            location            = "westeurope"
          }
        }
      }
      aks_clusters = {
        local = {
          aks1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-aks/providers/Microsoft.ContainerService/managedClusters/aks1" }
        }
      }
      postgresql_flexible_servers = {
        local = {
          pg1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-db/providers/Microsoft.DBforPostgreSQL/flexibleServers/pg1" }
        }
      }
    }
    settings = {
      backup_vault_key = "bv1"
      customer_managed_key = {
        key_vault_key_id = "https://kv1.vault.azure.net/keys/bkpkey/00000000000000000000000000000001"
      }
      kubernetes_cluster_policies = {
        aks_daily = {
          name                            = "aks-daily"
          backup_repeating_time_intervals = ["R/2026-01-01T02:00:00+00:00/P1D"]
          default_retention_rule = {
            life_cycle = [{ data_store_type = "OperationalStore", duration = "P7D" }]
          }
        }
      }
      kubernetes_cluster_instances = {
        aks1 = {
          name                         = "aks1"
          aks_cluster_key              = "aks1"
          policy_key                   = "aks_daily"
          snapshot_resource_group_name = "rg-aks-snap"
        }
      }
      postgresql_flexible_server_policies = {
        pg_weekly = {
          name                            = "pg-weekly"
          backup_repeating_time_intervals = ["R/2026-01-01T03:00:00+00:00/P1W"]
          default_retention_rule = {
            life_cycle = [{ data_store_type = "VaultStore", duration = "P30D" }]
          }
        }
      }
      postgresql_flexible_server_instances = {
        pg1 = {
          name                           = "pg1"
          postgresql_flexible_server_key = "pg1"
          policy_key                     = "pg_weekly"
        }
      }
    }
  }

  assert {
    condition     = length(azurerm_data_protection_backup_vault_customer_managed_key.cmk) == 1 && length(azurerm_data_protection_backup_instance_kubernetes_cluster.aks) == 1 && length(azurerm_data_protection_backup_instance_postgresql_flexible_server.pg) == 1
    error_message = "Expected CMK, AKS backup instance, and PostgreSQL Flexible Server backup instance."
  }
}
