module "diagnostics" {
  count  = length(try(var.settings.diagnostic_profiles, {})) > 0 ? 1 : 0
  source = "../../diagnostics"

  resource_id       = azurerm_application_load_balancer.alb.id
  resource_location = azurerm_application_load_balancer.alb.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = var.settings.diagnostic_profiles
}
