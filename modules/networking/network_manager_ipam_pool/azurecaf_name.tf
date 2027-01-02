resource "azurecaf_name" "ipam_pool" {
  name          = var.settings.name
  resource_type = "azurerm_network_manager_ipam_pool"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "static_cidr" {
  for_each      = var.settings.static_cidrs
  name          = each.value.name
  resource_type = "azurerm_network_manager_ipam_pool_static_cidr"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
