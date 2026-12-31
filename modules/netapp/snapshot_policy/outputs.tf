output "id" {
  description = "The ID of the NetApp Snapshot Policy."
  value       = azurerm_netapp_snapshot_policy.snapshot_policy.id
}

output "name" {
  description = "The name of the NetApp Snapshot Policy."
  value       = azurerm_netapp_snapshot_policy.snapshot_policy.name
}
