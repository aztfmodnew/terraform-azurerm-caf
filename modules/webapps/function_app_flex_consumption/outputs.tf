output "id" {
  description = "The ID of the Flex Consumption Function App."
  value       = azurerm_function_app_flex_consumption.func.id
}

output "name" {
  description = "The name of the Flex Consumption Function App."
  value       = azurerm_function_app_flex_consumption.func.name
}

output "default_hostname" {
  description = "The default hostname of the Flex Consumption Function App."
  value       = azurerm_function_app_flex_consumption.func.default_hostname
}

output "outbound_ip_addresses" {
  description = "Comma-separated list of outbound IP addresses."
  value       = azurerm_function_app_flex_consumption.func.outbound_ip_addresses
}

output "identity" {
  description = "The managed identity block of the Flex Consumption Function App."
  value       = azurerm_function_app_flex_consumption.func.identity
}

output "rbac_id" {
  description = "The principal ID of the Flex Consumption Function App system-assigned identity for CAF role_mapping."
  value       = try(azurerm_function_app_flex_consumption.func.identity[0].principal_id, null)
}
