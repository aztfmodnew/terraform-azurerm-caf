module "diagnostics" {
  count  = length(try(var.settings.diagnostic_profiles, {})) > 0 ? 1 : 0
  source = "../../diagnostics"

  resource_id       = azurerm_ai_foundry.hub.id
  resource_location = azurerm_ai_foundry.hub.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = var.settings.diagnostic_profiles
}
