
output "id" {
  description = "The ID of the Azure Firewall Policy"
  value       = azurerm_firewall_policy.fwpol.id
}

output "name" {
  description = "Name of the firewall policy"
  value       = azurerm_firewall_policy.fwpol.name
}

output "resource_group_name" {
  value = local.resource_group_name
}

output "identity" {
  description = "Identity block of the Azure Firewall Policy"
  value       = azurerm_firewall_policy.fwpol.identity
}
