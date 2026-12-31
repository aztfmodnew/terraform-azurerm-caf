output "id" {
  description = "The ID of the NetApp Account."
  value       = azurerm_netapp_account.account.id
}

output "name" {
  description = "The name of the NetApp Account."
  value       = azurerm_netapp_account.account.name
}

output "pools" {
  description = "Map of NetApp Capacity Pools."
  value       = module.pools
}

output "snapshot_policies" {
  description = "Map of NetApp Snapshot Policies."
  value       = module.snapshot_policies
}

output "backup_vaults" {
  description = "Map of NetApp Backup Vaults."
  value       = module.backup_vaults
}

output "backup_policies" {
  description = "Map of NetApp Backup Policies."
  value       = module.backup_policies
}

output "volume_groups_sap_hana" {
  description = "Map of NetApp SAP HANA Application Volume Groups."
  value       = module.volume_groups_sap_hana
}
