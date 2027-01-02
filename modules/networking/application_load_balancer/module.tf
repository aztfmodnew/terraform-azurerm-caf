resource "azurerm_application_load_balancer" "alb" {
  name                = azurecaf_name.alb.result
  location            = local.location
  resource_group_name = local.resource_group_name
  tags                = local.tags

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

resource "azurerm_application_load_balancer_frontend" "frontend" {
  for_each                     = var.settings.frontends
  name                         = azurecaf_name.frontend[each.key].result
  application_load_balancer_id = azurerm_application_load_balancer.alb.id
  tags                         = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_application_load_balancer_subnet_association" "subnet_association" {
  for_each                     = var.settings.subnet_associations
  name                         = azurecaf_name.subnet_association[each.key].result
  application_load_balancer_id = azurerm_application_load_balancer.alb.id
  subnet_id = coalesce(
    each.value.subnet_id,
    try(var.remote_objects.vnets[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.vnet_key].subnets[each.value.subnet_key].id, null),
    try(var.remote_objects.virtual_subnets[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.subnet_key].id, null)
  )
  tags = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_application_load_balancer_security_policy" "security_policy" {
  for_each                     = var.settings.security_policies
  name                         = azurecaf_name.security_policy[each.key].result
  location                     = local.location
  application_load_balancer_id = azurerm_application_load_balancer.alb.id
  web_application_firewall_policy_id = coalesce(
    each.value.web_application_firewall_policy_id,
    try(var.remote_objects.application_gateway_waf_policies[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.waf_policy_key].id, null)
  )
  tags = merge(local.tags, coalesce(each.value.tags, {}))
}
