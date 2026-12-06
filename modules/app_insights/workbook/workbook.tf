resource "azurerm_application_insights_workbook" "workbook" {
  name                 = var.settings.name
  resource_group_name  = local.resource_group_name
  location             = local.location
  display_name         = var.settings.display_name
  data_json            = var.settings.data_json
  source_id            = var.settings.source_id
  category             = var.settings.category
  description          = var.settings.description
  storage_container_id = var.settings.storage_container_id
  tags                 = merge(local.tags, try(var.settings.tags, null))

  dynamic "identity" {
    for_each = var.settings.identity == null ? [] : [var.settings.identity]

    content {
      type         = identity.value.type
      identity_ids = contains(["userassigned", "systemassigned, userassigned"], lower(identity.value.type)) ? local.managed_identities : null
    }
  }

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
