output "id" {
  description = "The ID of the Application Insights standard web test. Monitor metric alerts consume this ID; the provider already returns the `webTests` segment in camelCase."
  value       = azurerm_application_insights_standard_web_test.appiwt.id
}

output "synthetic_monitor_id" {
  description = "The unique ID of the Application Insights standard web test, typically the same value as its name."
  value       = azurerm_application_insights_standard_web_test.appiwt.synthetic_monitor_id
}
