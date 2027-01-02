module "diagnostics" {
  count  = length(try(var.settings.diagnostic_profiles, {})) > 0 ? 1 : 0
  source = "../../diagnostics"

  resource_id       = azurerm_key_vault_managed_hardware_security_module.mhsm.id
  resource_location = azurerm_key_vault_managed_hardware_security_module.mhsm.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = var.settings.diagnostic_profiles
}
