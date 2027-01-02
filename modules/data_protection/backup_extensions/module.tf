resource "azurerm_data_protection_backup_vault_customer_managed_key" "cmk" {
  count                           = var.settings.customer_managed_key != null ? 1 : 0
  data_protection_backup_vault_id = local.vault_id
  key_vault_key_id                = var.settings.customer_managed_key.key_vault_key_id
}

resource "azurerm_data_protection_backup_policy_kubernetes_cluster" "aks" {
  for_each                        = var.settings.kubernetes_cluster_policies
  name                            = azurecaf_name.aks_policy[each.key].result
  resource_group_name             = local.resource_group_name
  vault_name                      = local.vault_name
  backup_repeating_time_intervals = each.value.backup_repeating_time_intervals
  time_zone                       = each.value.time_zone

  default_retention_rule {
    dynamic "life_cycle" {
      for_each = each.value.default_retention_rule.life_cycle
      content {
        data_store_type = life_cycle.value.data_store_type
        duration        = life_cycle.value.duration
      }
    }
  }

  dynamic "retention_rule" {
    for_each = each.value.retention_rule
    content {
      name     = retention_rule.value.name
      priority = retention_rule.value.priority
      criteria {
        absolute_criteria      = retention_rule.value.criteria.absolute_criteria
        days_of_week           = retention_rule.value.criteria.days_of_week
        months_of_year         = retention_rule.value.criteria.months_of_year
        scheduled_backup_times = retention_rule.value.criteria.scheduled_backup_times
        weeks_of_month         = retention_rule.value.criteria.weeks_of_month
      }
      dynamic "life_cycle" {
        for_each = retention_rule.value.life_cycle
        content {
          data_store_type = life_cycle.value.data_store_type
          duration        = life_cycle.value.duration
        }
      }
    }
  }
}

resource "azurerm_data_protection_backup_instance_kubernetes_cluster" "aks" {
  for_each                     = var.settings.kubernetes_cluster_instances
  name                         = azurecaf_name.aks_instance[each.key].result
  location                     = coalesce(each.value.location, local.location)
  vault_id                     = local.vault_id
  snapshot_resource_group_name = each.value.snapshot_resource_group_name
  kubernetes_cluster_id = coalesce(
    each.value.kubernetes_cluster_id,
    try(var.remote_objects.aks_clusters[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.aks_cluster_key].id, null)
  )
  backup_policy_id = coalesce(
    each.value.backup_policy_id,
    try(azurerm_data_protection_backup_policy_kubernetes_cluster.aks[each.value.policy_key].id, null)
  )

  dynamic "backup_datasource_parameters" {
    for_each = each.value.backup_datasource_parameters == null ? [] : [each.value.backup_datasource_parameters]
    content {
      cluster_scoped_resources_enabled = backup_datasource_parameters.value.cluster_scoped_resources_enabled
      excluded_namespaces              = backup_datasource_parameters.value.excluded_namespaces
      excluded_resource_types          = backup_datasource_parameters.value.excluded_resource_types
      included_namespaces              = backup_datasource_parameters.value.included_namespaces
      included_resource_types          = backup_datasource_parameters.value.included_resource_types
      label_selectors                  = backup_datasource_parameters.value.label_selectors
      volume_snapshot_enabled          = backup_datasource_parameters.value.volume_snapshot_enabled
    }
  }
}

resource "azurerm_data_protection_backup_policy_postgresql_flexible_server" "pg" {
  for_each                        = var.settings.postgresql_flexible_server_policies
  name                            = azurecaf_name.pg_policy[each.key].result
  vault_id                        = local.vault_id
  backup_repeating_time_intervals = each.value.backup_repeating_time_intervals
  time_zone                       = each.value.time_zone

  default_retention_rule {
    dynamic "life_cycle" {
      for_each = each.value.default_retention_rule.life_cycle
      content {
        data_store_type = life_cycle.value.data_store_type
        duration        = life_cycle.value.duration
      }
    }
  }

  dynamic "retention_rule" {
    for_each = each.value.retention_rule
    content {
      name     = retention_rule.value.name
      priority = retention_rule.value.priority
      criteria {
        absolute_criteria      = retention_rule.value.criteria.absolute_criteria
        days_of_week           = retention_rule.value.criteria.days_of_week
        months_of_year         = retention_rule.value.criteria.months_of_year
        scheduled_backup_times = retention_rule.value.criteria.scheduled_backup_times
        weeks_of_month         = retention_rule.value.criteria.weeks_of_month
      }
      dynamic "life_cycle" {
        for_each = retention_rule.value.life_cycle
        content {
          data_store_type = life_cycle.value.data_store_type
          duration        = life_cycle.value.duration
        }
      }
    }
  }
}

resource "azurerm_data_protection_backup_instance_postgresql_flexible_server" "pg" {
  for_each = var.settings.postgresql_flexible_server_instances
  name     = azurecaf_name.pg_instance[each.key].result
  location = coalesce(each.value.location, local.location)
  vault_id = local.vault_id
  server_id = coalesce(
    each.value.server_id,
    try(var.remote_objects.postgresql_flexible_servers[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.postgresql_flexible_server_key].id, null)
  )
  backup_policy_id = coalesce(
    each.value.backup_policy_id,
    try(azurerm_data_protection_backup_policy_postgresql_flexible_server.pg[each.value.policy_key].id, null)
  )
}

resource "azurerm_data_protection_backup_policy_mysql_flexible_server" "mysql" {
  for_each                        = var.settings.mysql_flexible_server_policies
  name                            = azurecaf_name.mysql_policy[each.key].result
  vault_id                        = local.vault_id
  backup_repeating_time_intervals = each.value.backup_repeating_time_intervals
  time_zone                       = each.value.time_zone

  default_retention_rule {
    dynamic "life_cycle" {
      for_each = each.value.default_retention_rule.life_cycle
      content {
        data_store_type = life_cycle.value.data_store_type
        duration        = life_cycle.value.duration
      }
    }
  }

  dynamic "retention_rule" {
    for_each = each.value.retention_rule
    content {
      name     = retention_rule.value.name
      priority = retention_rule.value.priority
      criteria {
        absolute_criteria      = retention_rule.value.criteria.absolute_criteria
        days_of_week           = retention_rule.value.criteria.days_of_week
        months_of_year         = retention_rule.value.criteria.months_of_year
        scheduled_backup_times = retention_rule.value.criteria.scheduled_backup_times
        weeks_of_month         = retention_rule.value.criteria.weeks_of_month
      }
      dynamic "life_cycle" {
        for_each = retention_rule.value.life_cycle
        content {
          data_store_type = life_cycle.value.data_store_type
          duration        = life_cycle.value.duration
        }
      }
    }
  }
}

resource "azurerm_data_protection_backup_instance_mysql_flexible_server" "mysql" {
  for_each = var.settings.mysql_flexible_server_instances
  name     = azurecaf_name.mysql_instance[each.key].result
  location = coalesce(each.value.location, local.location)
  vault_id = local.vault_id
  server_id = coalesce(
    each.value.server_id,
    try(var.remote_objects.mysql_flexible_servers[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.mysql_flexible_server_key].id, null)
  )
  backup_policy_id = coalesce(
    each.value.backup_policy_id,
    try(azurerm_data_protection_backup_policy_mysql_flexible_server.mysql[each.value.policy_key].id, null)
  )
}

resource "azurerm_data_protection_backup_policy_cosmosdb_account" "cosmos" {
  for_each                        = var.settings.cosmosdb_account_policies
  name                            = azurecaf_name.cosmos_policy[each.key].result
  data_protection_backup_vault_id = local.vault_id
  backup_schedule                 = each.value.backup_schedule
  default_retention_duration      = each.value.default_retention_duration
  backup_frequency                = each.value.backup_frequency

  dynamic "weekly_retention_rule" {
    for_each = each.value.weekly_retention_rule == null ? [] : [each.value.weekly_retention_rule]
    content {
      duration     = weekly_retention_rule.value.duration
      days_of_week = weekly_retention_rule.value.days_of_week
    }
  }

  dynamic "monthly_retention_rule" {
    for_each = each.value.monthly_retention_rule == null ? [] : [each.value.monthly_retention_rule]
    content {
      duration       = monthly_retention_rule.value.duration
      days_of_week   = monthly_retention_rule.value.days_of_week
      weeks_of_month = monthly_retention_rule.value.weeks_of_month
    }
  }

  dynamic "yearly_retention_rule" {
    for_each = each.value.yearly_retention_rule == null ? [] : [each.value.yearly_retention_rule]
    content {
      duration       = yearly_retention_rule.value.duration
      days_of_week   = yearly_retention_rule.value.days_of_week
      months_of_year = yearly_retention_rule.value.months_of_year
      weeks_of_month = yearly_retention_rule.value.weeks_of_month
    }
  }
}

resource "azurerm_data_protection_backup_instance_cosmosdb_account" "cosmos" {
  for_each                        = var.settings.cosmosdb_account_instances
  name                            = azurecaf_name.cosmos_instance[each.key].result
  location                        = coalesce(each.value.location, local.location)
  data_protection_backup_vault_id = local.vault_id
  cosmosdb_account_id = coalesce(
    each.value.cosmosdb_account_id,
    try(var.remote_objects.cosmos_dbs[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.cosmosdb_account_key].id, null)
  )
  data_protection_backup_policy_cosmosdb_account_id = coalesce(
    each.value.data_protection_backup_policy_cosmosdb_account_id,
    try(azurerm_data_protection_backup_policy_cosmosdb_account.cosmos[each.value.policy_key].id, null)
  )
}

resource "azurerm_data_protection_backup_policy_data_lake_storage" "adls" {
  for_each                        = var.settings.data_lake_storage_policies
  name                            = azurecaf_name.adls_policy[each.key].result
  data_protection_backup_vault_id = local.vault_id
  backup_schedule                 = each.value.backup_schedule
  default_retention_duration      = each.value.default_retention_duration
  time_zone                       = each.value.time_zone

  dynamic "retention_rule" {
    for_each = each.value.retention_rule
    content {
      name                   = retention_rule.value.name
      duration               = retention_rule.value.duration
      absolute_criteria      = retention_rule.value.absolute_criteria
      days_of_week           = retention_rule.value.days_of_week
      months_of_year         = retention_rule.value.months_of_year
      scheduled_backup_times = retention_rule.value.scheduled_backup_times
      weeks_of_month         = retention_rule.value.weeks_of_month
    }
  }
}

resource "azurerm_data_protection_backup_instance_data_lake_storage" "adls" {
  for_each                        = var.settings.data_lake_storage_instances
  name                            = azurecaf_name.adls_instance[each.key].result
  location                        = coalesce(each.value.location, local.location)
  data_protection_backup_vault_id = local.vault_id
  storage_account_id = coalesce(
    each.value.storage_account_id,
    try(var.remote_objects.storage_accounts[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.storage_account_key].id, null)
  )
  storage_container_names = each.value.storage_container_names
  backup_policy_data_lake_storage_id = coalesce(
    each.value.backup_policy_data_lake_storage_id,
    try(azurerm_data_protection_backup_policy_data_lake_storage.adls[each.value.policy_key].id, null)
  )
}
