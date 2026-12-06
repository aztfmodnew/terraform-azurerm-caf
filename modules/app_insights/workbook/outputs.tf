output "id" {
  description = "The ID of the Application Insights workbook."
  value       = azurerm_application_insights_workbook.workbook.id
}

output "identity" {
  description = "The identity block of the workbook (type, principal_id, tenant_id, identity_ids), or an empty list when no identity is configured."
  value       = azurerm_application_insights_workbook.workbook.identity
}
