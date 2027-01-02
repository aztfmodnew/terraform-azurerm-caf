resource "azurecaf_name" "aks_policy" {
  for_each      = var.settings.kubernetes_cluster_policies
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_policy_kubernetes_cluster"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "aks_instance" {
  for_each      = var.settings.kubernetes_cluster_instances
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_instance_kubernetes_cluster"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "pg_policy" {
  for_each      = var.settings.postgresql_flexible_server_policies
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_policy_postgresql_flexible_server"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "pg_instance" {
  for_each      = var.settings.postgresql_flexible_server_instances
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_instance_postgresql_flexible_server"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "mysql_policy" {
  for_each      = var.settings.mysql_flexible_server_policies
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_policy_mysql_flexible_server"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "mysql_instance" {
  for_each      = var.settings.mysql_flexible_server_instances
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_instance_mysql_flexible_server"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "cosmos_policy" {
  for_each      = var.settings.cosmosdb_account_policies
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_policy_cosmosdb_account"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "cosmos_instance" {
  for_each      = var.settings.cosmosdb_account_instances
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_instance_cosmosdb_account"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "adls_policy" {
  for_each      = var.settings.data_lake_storage_policies
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_policy_data_lake_storage"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "adls_instance" {
  for_each      = var.settings.data_lake_storage_instances
  name          = each.value.name
  resource_type = "azurerm_data_protection_backup_instance_data_lake_storage"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
