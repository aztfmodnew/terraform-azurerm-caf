resource "azurerm_monitor_data_collection_endpoint" "dce" {
  name                          = azurecaf_name.dce.result
  resource_group_name           = local.resource_group_name
  location                      = local.location
  kind                          = var.settings.kind
  description                   = var.settings.description
  public_network_access_enabled = var.settings.public_network_access_enabled
  tags                          = local.tags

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
