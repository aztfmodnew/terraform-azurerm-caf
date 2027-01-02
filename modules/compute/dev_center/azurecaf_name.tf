resource "azurecaf_name" "dev_center" {
  name          = var.settings.name
  resource_type = "azurerm_dev_center"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "network_connection" {
  for_each      = var.settings.network_connections
  name          = each.value.name
  resource_type = "azurerm_dev_center_network_connection"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "attached_network" {
  for_each      = var.settings.attached_networks
  name          = each.value.name
  resource_type = "azurerm_dev_center_attached_network"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "catalog" {
  for_each      = var.settings.catalogs
  name          = each.value.name
  resource_type = "azurerm_dev_center_catalog"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "dev_box_definition" {
  for_each      = var.settings.dev_box_definitions
  name          = each.value.name
  resource_type = "azurerm_dev_center_dev_box_definition"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "environment_type" {
  for_each      = var.settings.environment_types
  name          = each.value.name
  resource_type = "azurerm_dev_center_environment_type"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "gallery" {
  for_each      = var.settings.galleries
  name          = each.value.name
  resource_type = "azurerm_dev_center_gallery"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "project" {
  for_each      = var.settings.projects
  name          = each.value.name
  resource_type = "azurerm_dev_center_project"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "project_pool" {
  for_each      = var.settings.project_pools
  name          = each.value.name
  resource_type = "azurerm_dev_center_project_pool"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
