module "diagnostics" {
  source = "../../diagnostics"
  count  = lookup(var.settings, "diagnostic_profiles", null) == null ? 0 : 1

  resource_id       = azurerm_service_plan.sp.id
  resource_location = azurerm_service_plan.sp.location
  diagnostics       = try(var.remote_objects.diagnostics, {})
  profiles          = var.settings.diagnostic_profiles
}
