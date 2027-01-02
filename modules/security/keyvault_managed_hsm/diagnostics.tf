module "diagnostics" {
  source = "../../diagnostics"

  for_each          = try(var.settings.diagnostic_profiles, {})
  resource_id       = azurerm_key_vault_managed_hardware_security_module.mhsm.id
  resource_location = azurerm_key_vault_managed_hardware_security_module.mhsm.location
  diagnostics       = var.remote_objects.diagnostics
  profiles          = { (each.key) = each.value }
}
