resource "azurerm_network_manager_ipam_pool" "ipam_pool" {
  name               = azurecaf_name.ipam_pool.result
  location           = local.location
  network_manager_id = local.network_manager_id
  address_prefixes   = var.settings.address_prefixes
  display_name       = var.settings.display_name
  description        = var.settings.description
  parent_pool_name   = var.settings.parent_pool_name
  tags               = local.tags

  dynamic "timeouts" {
    for_each = var.settings.timeouts == null ? [] : [var.settings.timeouts]
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}

resource "azurerm_network_manager_ipam_pool_static_cidr" "static_cidr" {
  for_each                           = var.settings.static_cidrs
  name                               = azurecaf_name.static_cidr[each.key].result
  ipam_pool_id                       = azurerm_network_manager_ipam_pool.ipam_pool.id
  address_prefixes                   = each.value.address_prefixes
  number_of_ip_addresses_to_allocate = each.value.number_of_ip_addresses_to_allocate
}
