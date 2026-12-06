output "id" {
  description = "The ID of the Application Insights web test."
  value       = azurerm_application_insights_web_test.appiwt.id
}

output "synthetic_monitor_id" {
  description = "The unique ID of the Application Insights web test, typically the same value as its name."
  value       = azurerm_application_insights_web_test.appiwt.synthetic_monitor_id
}
