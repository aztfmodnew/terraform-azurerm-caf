resource "azurecaf_name" "fleet" {
  name          = var.settings.name
  resource_type = "azurerm_kubernetes_fleet_manager"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "member" {
  for_each      = var.settings.members
  name          = each.value.name
  resource_type = "azurerm_kubernetes_fleet_member"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
