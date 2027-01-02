module "private_endpoints" {
  source   = "../../networking/private_endpoint"
  for_each = var.private_endpoints

  resource_id         = azurerm_eventgrid_namespace.namespace.id
  name                = each.value.name
  location            = local.location
  resource_group_name = local.resource_group_name
  subnet_id = coalesce(
    try(each.value.subnet_id, null),
    try(var.vnets[coalesce(try(each.value.lz_key, null), try(var.client_config.landingzone_key, null))][each.value.vnet_key].subnets[each.value.subnet_key].id, null),
    try(var.virtual_subnets[coalesce(try(each.value.lz_key, null), try(var.client_config.landingzone_key, null))][each.value.subnet_key].id, null)
  )
  settings        = each.value
  global_settings = var.global_settings
  tags            = local.tags
  base_tags       = var.base_tags
  private_dns     = var.private_dns
  client_config   = var.client_config
}
