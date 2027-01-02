resource "azurecaf_name" "cache_rule" {
  name          = var.settings.name
  resource_type = "azurerm_container_registry_cache_rule"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "credential_set" {
  count         = var.settings.credential_set != null ? 1 : 0
  name          = var.settings.credential_set.name
  resource_type = "azurerm_container_registry_credential_set"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
