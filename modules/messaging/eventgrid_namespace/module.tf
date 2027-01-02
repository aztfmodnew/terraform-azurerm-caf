resource "azurerm_eventgrid_namespace" "namespace" {
  name                  = azurecaf_name.egns.result
  location              = local.location
  resource_group_name   = local.resource_group_name
  sku                   = var.settings.sku
  capacity              = var.settings.capacity
  public_network_access = var.settings.public_network_access
  tags                  = local.tags

  dynamic "identity" {
    for_each = var.settings.identity == null ? [] : [var.settings.identity]
    content {
      type         = identity.value.type
      identity_ids = length(local.managed_identities) > 0 ? local.managed_identities : null
    }
  }

  dynamic "inbound_ip_rule" {
    for_each = var.settings.inbound_ip_rule
    content {
      ip_mask = inbound_ip_rule.value.ip_mask
      action  = inbound_ip_rule.value.action
    }
  }

  dynamic "topic_spaces_configuration" {
    for_each = var.settings.topic_spaces_configuration
    content {
      alternative_authentication_name_source          = topic_spaces_configuration.value.alternative_authentication_name_source
      maximum_client_sessions_per_authentication_name = topic_spaces_configuration.value.maximum_client_sessions_per_authentication_name
      maximum_session_expiry_in_hours                 = topic_spaces_configuration.value.maximum_session_expiry_in_hours
      route_topic_id                                  = topic_spaces_configuration.value.route_topic_id

      dynamic "dynamic_routing_enrichment" {
        for_each = topic_spaces_configuration.value.dynamic_routing_enrichment
        content {
          key   = dynamic_routing_enrichment.value.key
          value = dynamic_routing_enrichment.value.value
        }
      }

      dynamic "static_routing_enrichment" {
        for_each = topic_spaces_configuration.value.static_routing_enrichment
        content {
          key   = static_routing_enrichment.value.key
          value = static_routing_enrichment.value.value
        }
      }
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

resource "azurerm_eventgrid_namespace_topic" "topic" {
  for_each                = var.settings.topics
  name                    = azurecaf_name.topic[each.key].result
  eventgrid_namespace_id  = azurerm_eventgrid_namespace.namespace.id
  event_retention_in_days = each.value.event_retention_in_days
}
