module "diagnostics" {
  count  = length(try(var.settings.diagnostic_profiles, {})) > 0 ? 1 : 0
  source = "../../diagnostics"

  resource_id       = azurerm_function_app_flex_consumption.func.id
  resource_location = azurerm_function_app_flex_consumption.func.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = var.settings.diagnostic_profiles
}
