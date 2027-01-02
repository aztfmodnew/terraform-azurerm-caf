resource "azurerm_email_communication_service" "ecs" {
  name                = azurecaf_name.ecs.result
  resource_group_name = local.resource_group_name
  data_location       = var.settings.data_location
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

resource "azurerm_email_communication_service_domain" "domain" {
  for_each                         = var.settings.domains
  name                             = each.value.name
  email_service_id                 = azurerm_email_communication_service.ecs.id
  domain_management                = each.value.domain_management
  user_engagement_tracking_enabled = each.value.user_engagement_tracking_enabled
  tags                             = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_email_communication_service_domain_sender_username" "sender" {
  for_each                = local.sender_usernames_flat
  name                    = azurecaf_name.sender_username[each.key].result
  email_service_domain_id = azurerm_email_communication_service_domain.domain[each.value.domain_key].id
  display_name            = each.value.display_name
}

resource "azurerm_communication_service_email_domain_association" "association" {
  for_each = var.settings.communication_service_associations
  communication_service_id = coalesce(
    each.value.communication_service_id,
    try(var.remote_objects.communication_services[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.communication_service_key].id, null)
  )
  email_service_domain_id = azurerm_email_communication_service_domain.domain[each.value.domain_key].id
}
