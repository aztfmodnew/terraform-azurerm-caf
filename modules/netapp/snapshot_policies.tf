module "snapshot_policies" {
  source   = "./snapshot_policy"
  for_each = try(var.settings.snapshot_policies, {})

  global_settings     = var.global_settings
  account_name        = azurerm_netapp_account.account.name
  resource_group_name = azurerm_netapp_account.account.resource_group_name
  location            = azurerm_netapp_account.account.location
  settings            = each.value
  tags                = merge(local.tags, try(each.value.tags, {}))
}
