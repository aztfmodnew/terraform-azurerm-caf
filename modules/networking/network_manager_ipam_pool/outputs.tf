output "id" {
  description = "The ID of the Network Manager IPAM Pool."
  value       = azurerm_network_manager_ipam_pool.ipam_pool.id
}

output "name" {
  description = "The name of the Network Manager IPAM Pool."
  value       = azurerm_network_manager_ipam_pool.ipam_pool.name
}

output "static_cidrs" {
  description = "Map of created Static CIDR allocations in the IPAM Pool."
  value = {
    for k, v in azurerm_network_manager_ipam_pool_static_cidr.static_cidr : k => {
      id   = v.id
      name = v.name
    }
  }
}
