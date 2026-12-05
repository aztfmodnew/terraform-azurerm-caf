output "id" {
  value       = azurerm_api_management_api_policy.apim.id
  description = "The ID of the API Management API Policy."
}

output "xml_content" {
  value       = azurerm_api_management_api_policy.apim.xml_content
  description = "Inline policy XML configured on the API policy resource."
}

output "xml_link" {
  value       = azurerm_api_management_api_policy.apim.xml_link
  description = "Policy XML URL configured on the API policy resource."
}
