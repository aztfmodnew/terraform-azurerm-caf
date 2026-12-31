module "diagnostics" {
  source = "../diagnostics"
  count  = lookup(var.settings, "diagnostic_profiles", null) == null ? 0 : 1

  resource_id       = azurerm_search_service.search_service.id
  resource_location = azurerm_search_service.search_service.location
  diagnostics       = var.diagnostics
  profiles          = var.settings.diagnostic_profiles
}
