module "diagnostics" {
  source = "../../diagnostics"

  for_each          = try(var.settings.diagnostic_profiles, {})
  resource_id       = azurerm_ai_foundry.hub.id
  resource_location = azurerm_ai_foundry.hub.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = { (each.key) = each.value }
}
