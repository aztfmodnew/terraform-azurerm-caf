module "backup_vaults" {
  source   = "./backup_vault"
  for_each = try(var.settings.backup_vaults, {})

  global_settings     = var.global_settings
  account_name        = azurerm_netapp_account.account.name
  resource_group_name = azurerm_netapp_account.account.resource_group_name
  location            = azurerm_netapp_account.account.location
  settings            = each.value
  tags                = merge(local.tags, try(each.value.tags, {}))
}
