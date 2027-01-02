resource "azurerm_monitor_data_collection_rule_association" "dcra" {
  name                        = try(azurecaf_name.dcra[0].result, null)
  target_resource_id          = var.settings.target_resource_id
  data_collection_rule_id     = local.data_collection_rule_id
  data_collection_endpoint_id = local.data_collection_endpoint_id
  description                 = var.settings.description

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
