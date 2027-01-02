module "diagnostics" {
  count  = length(try(var.settings.diagnostic_profiles, {})) > 0 ? 1 : 0
  source = "../../diagnostics"

  resource_id       = azurerm_eventgrid_namespace.namespace.id
  resource_location = azurerm_eventgrid_namespace.namespace.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = var.settings.diagnostic_profiles
}
