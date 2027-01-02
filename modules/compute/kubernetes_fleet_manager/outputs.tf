output "id" {
  description = "The ID of the Kubernetes Fleet Manager."
  value       = azurerm_kubernetes_fleet_manager.fleet.id
}

output "name" {
  description = "The name of the Kubernetes Fleet Manager."
  value       = azurerm_kubernetes_fleet_manager.fleet.name
}

output "members" {
  description = "Map of attached Kubernetes Fleet Members."
  value = {
    for k, v in azurerm_kubernetes_fleet_member.member : k => {
      id   = v.id
      name = v.name
    }
  }
}
