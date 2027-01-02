output "id" {
  description = "The ID of the Managed HSM."
  value       = azurerm_key_vault_managed_hardware_security_module.mhsm.id
}

output "name" {
  description = "The name of the Managed HSM."
  value       = azurerm_key_vault_managed_hardware_security_module.mhsm.name
}

output "hsm_uri" {
  description = "The URI of the Managed HSM."
  value       = azurerm_key_vault_managed_hardware_security_module.mhsm.hsm_uri
}
