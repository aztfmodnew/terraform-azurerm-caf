resource "azurecaf_name" "backup_policy" {
  name          = var.settings.name
  prefixes      = var.global_settings.prefixes
  resource_type = "azurerm_netapp_backup_policy"
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_netapp_backup_policy" "backup_policy" {
  name                    = azurecaf_name.backup_policy.result
  location                = var.location
  resource_group_name     = var.resource_group_name
  account_name            = var.account_name
  daily_backups_to_keep   = try(var.settings.daily_backups_to_keep, null)
  weekly_backups_to_keep  = try(var.settings.weekly_backups_to_keep, null)
  monthly_backups_to_keep = try(var.settings.monthly_backups_to_keep, null)
  enabled                 = try(var.settings.enabled, true)
  tags                    = var.tags

  dynamic "timeouts" {
    for_each = try(var.settings.timeouts, null) == null ? [] : [var.settings.timeouts]

    content {
      create = try(timeouts.value.create, null)
      read   = try(timeouts.value.read, null)
      update = try(timeouts.value.update, null)
      delete = try(timeouts.value.delete, null)
    }
  }
}
