output "id" {
  description = "The ID of the Application Load Balancer."
  value       = azurerm_application_load_balancer.alb.id
}

output "name" {
  description = "The name of the Application Load Balancer."
  value       = azurerm_application_load_balancer.alb.name
}

output "primary_configuration_endpoint" {
  description = "The primary configuration endpoint of the Application Load Balancer."
  value       = azurerm_application_load_balancer.alb.primary_configuration_endpoint
}

output "frontends" {
  description = "Map of created Application Load Balancer Frontends."
  value = {
    for k, v in azurerm_application_load_balancer_frontend.frontend : k => {
      id                          = v.id
      name                        = v.name
      fully_qualified_domain_name = v.fully_qualified_domain_name
    }
  }
}

output "subnet_associations" {
  description = "Map of created Application Load Balancer Subnet Associations."
  value = {
    for k, v in azurerm_application_load_balancer_subnet_association.subnet_association : k => {
      id   = v.id
      name = v.name
    }
  }
}

output "security_policies" {
  description = "Map of created Application Load Balancer Security Policies."
  value = {
    for k, v in azurerm_application_load_balancer_security_policy.security_policy : k => {
      id   = v.id
      name = v.name
    }
  }
}
