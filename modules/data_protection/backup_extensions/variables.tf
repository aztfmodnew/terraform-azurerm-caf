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
  description = "Default Azure region for backup instances."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Optional resource group object for default location and resource group name."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Resource group name of the Backup Vault (required for AKS backup policies)."
  type        = string
  default     = null
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (backup_vaults, aks_clusters, postgresql_flexible_servers, mysql_flexible_servers, cosmos_dbs, storage_accounts)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Data Protection Backup Vault extensions (CMK, and AKS, PostgreSQL Flexible Server, MySQL Flexible Server, Cosmos DB, and ADLS Gen2 backup policies & instances). Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - backup_vault_id / backup_vault_key / backup_vault_lz_key / lz_key - (Required) Target Backup Vault reference.
      - backup_vault_name - (Optional) Backup Vault name (required for AKS backup policies if not resolved via remote_objects).
      - customer_managed_key - (Optional) Backup Vault CMK block (key_vault_key_id).
      - kubernetes_cluster_policies / kubernetes_cluster_instances - (Optional) AKS backup policies and instances.
      - postgresql_flexible_server_policies / postgresql_flexible_server_instances - (Optional) PostgreSQL Flexible Server backup policies and instances.
      - mysql_flexible_server_policies / mysql_flexible_server_instances - (Optional) MySQL Flexible Server backup policies and instances.
      - cosmosdb_account_policies / cosmosdb_account_instances - (Optional) Cosmos DB account backup policies and instances.
      - data_lake_storage_policies / data_lake_storage_instances - (Optional) ADLS Gen2 backup policies and instances.
  DESCRIPTION
  type = object({
    backup_vault_id     = optional(string)
    backup_vault_key    = optional(string)
    backup_vault_lz_key = optional(string)
    backup_vault_name   = optional(string)
    lz_key              = optional(string)

    customer_managed_key = optional(object({
      key_vault_key_id = string
    }))

    kubernetes_cluster_policies = optional(map(object({
      name                            = string
      backup_repeating_time_intervals = list(string)
      time_zone                       = optional(string)
      default_retention_rule = object({
        life_cycle = list(object({
          data_store_type = string
          duration        = string
        }))
      })
      retention_rule = optional(list(object({
        name     = string
        priority = number
        criteria = object({
          absolute_criteria      = optional(string)
          days_of_week           = optional(list(string))
          months_of_year         = optional(list(string))
          scheduled_backup_times = optional(list(string))
          weeks_of_month         = optional(list(string))
        })
        life_cycle = list(object({
          data_store_type = string
          duration        = string
        }))
      })), [])
    })), {})

    kubernetes_cluster_instances = optional(map(object({
      name                         = string
      location                     = optional(string)
      kubernetes_cluster_id        = optional(string)
      aks_cluster_key              = optional(string)
      lz_key                       = optional(string)
      backup_policy_id             = optional(string)
      policy_key                   = optional(string)
      snapshot_resource_group_name = string
      backup_datasource_parameters = optional(object({
        cluster_scoped_resources_enabled = optional(bool)
        excluded_namespaces              = optional(list(string))
        excluded_resource_types          = optional(list(string))
        included_namespaces              = optional(list(string))
        included_resource_types          = optional(list(string))
        label_selectors                  = optional(list(string))
        volume_snapshot_enabled          = optional(bool)
      }))
    })), {})

    postgresql_flexible_server_policies = optional(map(object({
      name                            = string
      backup_repeating_time_intervals = list(string)
      time_zone                       = optional(string)
      default_retention_rule = object({
        life_cycle = list(object({
          data_store_type = string
          duration        = string
        }))
      })
      retention_rule = optional(list(object({
        name     = string
        priority = number
        criteria = object({
          absolute_criteria      = optional(string)
          days_of_week           = optional(list(string))
          months_of_year         = optional(list(string))
          scheduled_backup_times = optional(list(string))
          weeks_of_month         = optional(list(string))
        })
        life_cycle = list(object({
          data_store_type = string
          duration        = string
        }))
      })), [])
    })), {})

    postgresql_flexible_server_instances = optional(map(object({
      name                           = string
      location                       = optional(string)
      server_id                      = optional(string)
      postgresql_flexible_server_key = optional(string)
      lz_key                         = optional(string)
      backup_policy_id               = optional(string)
      policy_key                     = optional(string)
    })), {})

    mysql_flexible_server_policies = optional(map(object({
      name                            = string
      backup_repeating_time_intervals = list(string)
      time_zone                       = optional(string)
      default_retention_rule = object({
        life_cycle = list(object({
          data_store_type = string
          duration        = string
        }))
      })
      retention_rule = optional(list(object({
        name     = string
        priority = number
        criteria = object({
          absolute_criteria      = optional(string)
          days_of_week           = optional(list(string))
          months_of_year         = optional(list(string))
          scheduled_backup_times = optional(list(string))
          weeks_of_month         = optional(list(string))
        })
        life_cycle = list(object({
          data_store_type = string
          duration        = string
        }))
      })), [])
    })), {})

    mysql_flexible_server_instances = optional(map(object({
      name                      = string
      location                  = optional(string)
      server_id                 = optional(string)
      mysql_flexible_server_key = optional(string)
      lz_key                    = optional(string)
      backup_policy_id          = optional(string)
      policy_key                = optional(string)
    })), {})

    cosmosdb_account_policies = optional(map(object({
      name                       = string
      backup_schedule            = string
      default_retention_duration = string
      backup_frequency           = optional(string)
      weekly_retention_rule = optional(object({
        duration     = string
        days_of_week = optional(list(string))
      }))
      monthly_retention_rule = optional(object({
        duration       = string
        days_of_week   = optional(list(string))
        weeks_of_month = optional(list(string))
      }))
      yearly_retention_rule = optional(object({
        duration       = string
        days_of_week   = optional(list(string))
        months_of_year = optional(list(string))
        weeks_of_month = optional(list(string))
      }))
    })), {})

    cosmosdb_account_instances = optional(map(object({
      name                                              = string
      location                                          = optional(string)
      cosmosdb_account_id                               = optional(string)
      cosmosdb_account_key                              = optional(string)
      lz_key                                            = optional(string)
      data_protection_backup_policy_cosmosdb_account_id = optional(string)
      policy_key                                        = optional(string)
    })), {})

    data_lake_storage_policies = optional(map(object({
      name                       = string
      backup_schedule            = list(string)
      default_retention_duration = string
      time_zone                  = optional(string)
      retention_rule = optional(list(object({
        name                   = string
        duration               = string
        absolute_criteria      = optional(string)
        days_of_week           = optional(list(string))
        months_of_year         = optional(list(string))
        scheduled_backup_times = optional(list(string))
        weeks_of_month         = optional(list(string))
      })), [])
    })), {})

    data_lake_storage_instances = optional(map(object({
      name                               = string
      location                           = optional(string)
      storage_account_id                 = optional(string)
      storage_account_key                = optional(string)
      lz_key                             = optional(string)
      storage_container_names            = list(string)
      backup_policy_data_lake_storage_id = optional(string)
      policy_key                         = optional(string)
    })), {})
  })

  validation {
    condition     = var.settings.backup_vault_id != null || var.settings.backup_vault_key != null
    error_message = "Either settings.backup_vault_id or settings.backup_vault_key must be provided."
  }
}
