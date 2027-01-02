output "id" {
  description = "The ID of the Email Communication Service."
  value       = azurerm_email_communication_service.ecs.id
}

output "name" {
  description = "The name of the Email Communication Service."
  value       = azurerm_email_communication_service.ecs.name
}

output "domains" {
  description = "Map of Email Communication Service Domains."
  value = {
    for k, v in azurerm_email_communication_service_domain.domain : k => {
      id               = v.id
      name             = v.name
      mail_from_sender = v.mail_from_sender_domain
    }
  }
}

output "sender_usernames" {
  description = "Map of Email Communication Service Domain Sender Usernames."
  value = {
    for k, v in azurerm_email_communication_service_domain_sender_username.sender : k => {
      id   = v.id
      name = v.name
    }
  }
}
