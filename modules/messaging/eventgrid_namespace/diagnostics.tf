module "diagnostics" {
  source = "../../diagnostics"

  for_each          = try(var.settings.diagnostic_profiles, {})
  resource_id       = azurerm_eventgrid_namespace.namespace.id
  resource_location = azurerm_eventgrid_namespace.namespace.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = { (each.key) = each.value }
}
