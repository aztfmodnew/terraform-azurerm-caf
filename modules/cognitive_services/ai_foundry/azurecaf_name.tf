resource "azurecaf_name" "aif" {
  name          = var.settings.name
  resource_type = "azurerm_ai_foundry"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "project" {
  for_each      = var.settings.projects
  name          = each.value.name
  resource_type = "azurerm_ai_foundry_project"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
