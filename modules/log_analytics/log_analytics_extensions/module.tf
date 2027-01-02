resource "azurerm_log_analytics_cluster" "cluster" {
  for_each            = var.settings.clusters
  name                = azurecaf_name.cluster[each.key].result
  resource_group_name = local.resource_group_name
  location            = local.location
  size_gb             = each.value.size_gb
  tags                = merge(local.tags, coalesce(each.value.tags, {}))

  identity {
    type         = each.value.identity.type
    identity_ids = each.value.identity.identity_ids
  }
}

resource "azurerm_log_analytics_cluster_customer_managed_key" "cmk" {
  for_each                 = { for k, v in var.settings.clusters : k => v if v.key_vault_key_id != null }
  log_analytics_cluster_id = azurerm_log_analytics_cluster.cluster[each.key].id
  key_vault_key_id         = each.value.key_vault_key_id
}

resource "azurerm_log_analytics_data_export_rule" "export_rule" {
  for_each                = var.settings.data_export_rules
  name                    = azurecaf_name.data_export_rule[each.key].result
  resource_group_name     = local.resource_group_name
  workspace_resource_id   = local.workspace_id
  destination_resource_id = each.value.destination_resource_id
  table_names             = each.value.table_names
  enabled                 = each.value.enabled
}

resource "azurerm_log_analytics_linked_storage_account" "linked_storage" {
  for_each            = var.settings.linked_storage_accounts
  data_source_type    = each.value.data_source_type
  resource_group_name = local.resource_group_name
  workspace_id        = local.workspace_id
  storage_account_ids = distinct(concat(
    each.value.storage_account_ids,
    [for k in each.value.storage_account_keys : var.remote_objects.storage_accounts[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][k].id]
  ))
}

resource "azurerm_log_analytics_query_pack" "query_pack" {
  for_each            = var.settings.query_packs
  name                = azurecaf_name.query_pack[each.key].result
  resource_group_name = local.resource_group_name
  location            = local.location
  tags                = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_log_analytics_query_pack_query" "query" {
  for_each = var.settings.query_pack_queries
  name     = each.value.name
  query_pack_id = coalesce(
    each.value.query_pack_id,
    try(azurerm_log_analytics_query_pack.query_pack[each.value.query_pack_key].id, null)
  )
  display_name             = each.value.display_name
  body                     = each.value.body
  description              = each.value.description
  categories               = each.value.categories
  resource_types           = each.value.resource_types
  solutions                = each.value.solutions
  additional_settings_json = each.value.additional_settings_json
  tags                     = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_log_analytics_saved_search" "saved_search" {
  for_each                   = var.settings.saved_searches
  name                       = azurecaf_name.saved_search[each.key].result
  log_analytics_workspace_id = local.workspace_id
  category                   = each.value.category
  display_name               = each.value.display_name
  query                      = each.value.query
  function_alias             = each.value.function_alias
  function_parameters        = each.value.function_parameters
  tags                       = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_log_analytics_workspace_table" "table" {
  for_each                = var.settings.workspace_tables
  workspace_id            = local.workspace_id
  name                    = each.value.name
  plan                    = each.value.plan
  retention_in_days       = each.value.retention_in_days
  total_retention_in_days = each.value.total_retention_in_days
}

resource "azurerm_log_analytics_workspace_table_custom_log" "custom_log" {
  for_each                = var.settings.workspace_table_custom_logs
  workspace_id            = local.workspace_id
  name                    = each.value.name
  display_name            = each.value.display_name
  description             = each.value.description
  plan                    = each.value.plan
  retention_in_days       = each.value.retention_in_days
  total_retention_in_days = each.value.total_retention_in_days

  dynamic "column" {
    for_each = each.value.column
    content {
      name         = column.value.name
      type         = column.value.type
      display_name = column.value.display_name
      description  = column.value.description
    }
  }
}

resource "azurerm_log_analytics_workspace_table_microsoft" "microsoft_table" {
  for_each                = var.settings.workspace_table_microsofts
  workspace_id            = local.workspace_id
  name                    = each.value.name
  display_name            = each.value.display_name
  description             = each.value.description
  labels                  = each.value.labels
  retention_in_days       = each.value.retention_in_days
  total_retention_in_days = each.value.total_retention_in_days

  dynamic "column" {
    for_each = each.value.column
    content {
      name               = column.value.name
      type               = column.value.type
      display_name       = column.value.display_name
      description        = column.value.description
      display_by_default = column.value.display_by_default
      hidden             = column.value.hidden
    }
  }
}

resource "azurerm_log_analytics_datasource_windows_event" "win_event" {
  for_each            = var.settings.datasource_windows_events
  name                = azurecaf_name.windows_event[each.key].result
  resource_group_name = local.resource_group_name
  workspace_name      = local.workspace_name
  event_log_name      = each.value.event_log_name
  event_types         = each.value.event_types
}

resource "azurerm_log_analytics_datasource_windows_performance_counter" "win_perf" {
  for_each            = var.settings.datasource_windows_performance_counters
  name                = azurecaf_name.windows_perf[each.key].result
  resource_group_name = local.resource_group_name
  workspace_name      = local.workspace_name
  object_name         = each.value.object_name
  instance_name       = each.value.instance_name
  counter_name        = each.value.counter_name
  interval_seconds    = each.value.interval_seconds
}
