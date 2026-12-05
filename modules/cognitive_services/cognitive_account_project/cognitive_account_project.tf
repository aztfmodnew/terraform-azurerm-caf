resource "azurerm_cognitive_account_project" "project" {
  name                 = azurecaf_name.project.result
  cognitive_account_id = var.cognitive_account_id
  location             = local.location
  description          = try(var.settings.description, null)
  display_name         = try(var.settings.display_name, null)

  identity {
    type         = local.managed_identity_type
    identity_ids = contains(["userassigned", "systemassigned, userassigned"], lower(local.managed_identity_type)) ? local.managed_identities : null
  }

  tags = local.tags

  dynamic "timeouts" {
    for_each = try(var.settings.timeouts, null) == null ? [] : [var.settings.timeouts]
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}
