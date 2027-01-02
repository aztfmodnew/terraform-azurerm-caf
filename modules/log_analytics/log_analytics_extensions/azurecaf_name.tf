resource "azurecaf_name" "cluster" {
  for_each      = var.settings.clusters
  name          = each.value.name
  resource_type = "azurerm_log_analytics_cluster"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "data_export_rule" {
  for_each      = var.settings.data_export_rules
  name          = each.value.name
  resource_type = "azurerm_log_analytics_data_export_rule"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "query_pack" {
  for_each      = var.settings.query_packs
  name          = each.value.name
  resource_type = "azurerm_log_analytics_query_pack"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "saved_search" {
  for_each      = var.settings.saved_searches
  name          = each.value.name
  resource_type = "azurerm_log_analytics_saved_search"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "windows_event" {
  for_each      = var.settings.datasource_windows_events
  name          = each.value.name
  resource_type = "azurerm_log_analytics_datasource_windows_event"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "windows_perf" {
  for_each      = var.settings.datasource_windows_performance_counters
  name          = each.value.name
  resource_type = "azurerm_log_analytics_datasource_windows_performance_counter"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
