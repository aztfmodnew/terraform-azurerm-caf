resource "azurerm_kubernetes_fleet_manager" "fleet" {
  name                = azurecaf_name.fleet.result
  location            = local.location
  resource_group_name = local.resource_group_name
  tags                = local.tags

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

resource "azurerm_kubernetes_fleet_member" "member" {
  for_each            = var.settings.members
  name                = azurecaf_name.member[each.key].result
  kubernetes_fleet_id = azurerm_kubernetes_fleet_manager.fleet.id
  kubernetes_cluster_id = coalesce(
    each.value.kubernetes_cluster_id,
    try(var.remote_objects.aks_clusters[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.aks_cluster_key].id, null)
  )
  group = each.value.group
}
