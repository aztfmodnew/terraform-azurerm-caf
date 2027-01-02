resource "azurerm_data_protection_resource_guard" "guard" {
  name                                    = azurecaf_name.resource_guard.result
  resource_group_name                     = local.resource_group_name
  location                                = local.location
  vault_critical_operation_exclusion_list = var.settings.vault_critical_operation_exclusion_list
  tags                                    = local.tags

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

resource "azurerm_data_protection_backup_vault_resource_guard_association" "association" {
  for_each = var.settings.vault_associations

  data_protection_resource_guard_id = azurerm_data_protection_resource_guard.guard.id
  data_protection_backup_vault_id = coalesce(
    each.value.data_protection_backup_vault_id,
    try(var.remote_objects.backup_vaults[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.backup_vault_key].id, null)
  )
}
