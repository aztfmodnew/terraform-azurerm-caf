output "id" {
  description = "The ID of the NetApp SAP HANA Application Volume Group."
  value       = azurerm_netapp_volume_group_sap_hana.sap_hana.id
}

output "name" {
  description = "The name of the NetApp SAP HANA Application Volume Group."
  value       = azurerm_netapp_volume_group_sap_hana.sap_hana.name
}
