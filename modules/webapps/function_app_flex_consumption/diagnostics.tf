module "diagnostics" {
  source = "../../diagnostics"

  for_each          = try(var.settings.diagnostic_profiles, {})
  resource_id       = azurerm_function_app_flex_consumption.func.id
  resource_location = azurerm_function_app_flex_consumption.func.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = { (each.key) = each.value }
}
