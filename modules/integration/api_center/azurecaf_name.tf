resource "azurecaf_name" "service" {
  count = local.create_service ? 1 : 0

  name          = var.settings.name
  resource_type = "azurerm_api_center"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}

resource "azurecaf_name" "workspaces" {
  for_each = { for key, workspace in local.workspaces : key => workspace if workspace.create }

  name          = each.value.name
  resource_type = "azurerm_api_center_workspace"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}

resource "azurecaf_name" "environments" {
  for_each = local.environments

  name          = each.value.name
  resource_type = "azurerm_api_center_environment"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}

resource "azurecaf_name" "apis" {
  for_each = local.apis

  name          = each.value.name
  resource_type = "azurerm_api_center_api"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}

resource "azurecaf_name" "api_versions" {
  for_each = local.api_versions

  name          = each.value.name
  resource_type = "azurerm_api_center_api_version"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}

resource "azurecaf_name" "definitions" {
  for_each = local.definitions

  name          = each.value.name
  resource_type = "azurerm_api_center_api_definition"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}

resource "azurecaf_name" "deployments" {
  for_each = local.deployments

  name          = each.value.name
  resource_type = "azurerm_api_center_api_deployment"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}

resource "azurecaf_name" "metadata_schemas" {
  for_each = local.metadata_schemas

  name          = each.value.name
  resource_type = "azurerm_api_center_metadata_schema"
  prefixes      = try(var.global_settings.prefixes, null)
  suffixes      = try(var.global_settings.suffixes, null)
  random_length = try(var.global_settings.random_length, 0)
  clean_input   = try(var.global_settings.clean_input, true)
  passthrough   = try(var.global_settings.passthrough, false)
}
