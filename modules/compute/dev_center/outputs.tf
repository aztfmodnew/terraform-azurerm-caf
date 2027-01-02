output "id" {
  description = "The ID of the Dev Center."
  value       = azurerm_dev_center.dc.id
}

output "name" {
  description = "The name of the Dev Center."
  value       = azurerm_dev_center.dc.name
}

output "dev_center_uri" {
  description = "The URI of the Dev Center."
  value       = azurerm_dev_center.dc.dev_center_uri
}

output "identity" {
  description = "The managed identity block of the Dev Center."
  value       = azurerm_dev_center.dc.identity
}

output "rbac_id" {
  description = "The principal ID of the Dev Center system-assigned identity for CAF role_mapping."
  value       = try(azurerm_dev_center.dc.identity[0].principal_id, null)
}

output "projects" {
  description = "Map of Dev Center Projects."
  value       = { for k, v in azurerm_dev_center_project.project : k => { id = v.id, name = v.name, dev_center_uri = v.dev_center_uri } }
}

output "project_pools" {
  description = "Map of Dev Center Project Pools."
  value       = { for k, v in azurerm_dev_center_project_pool.pool : k => { id = v.id, name = v.name } }
}
