module "volume_groups_sap_hana" {
  source   = "./volume_group_sap_hana"
  for_each = try(var.settings.volume_groups_sap_hana, {})

  global_settings            = var.global_settings
  client_config              = var.client_config
  account_name               = azurerm_netapp_account.account.name
  resource_group_name        = azurerm_netapp_account.account.resource_group_name
  location                   = azurerm_netapp_account.account.location
  settings                   = each.value
  pools                      = module.pools
  snapshot_policies          = module.snapshot_policies
  vnets                      = var.vnets
  proximity_placement_groups = var.proximity_placement_groups
  base_tags                  = local.tags
}
