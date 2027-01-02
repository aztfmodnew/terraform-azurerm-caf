resource "azurerm_ai_foundry" "hub" {
  name                           = azurecaf_name.aif.result
  location                       = local.location
  resource_group_name            = local.resource_group_name
  key_vault_id                   = local.key_vault_id
  storage_account_id             = local.storage_account_id
  application_insights_id        = local.application_insights_id
  container_registry_id          = local.container_registry_id
  description                    = var.settings.description
  friendly_name                  = var.settings.friendly_name
  high_business_impact_enabled   = var.settings.high_business_impact_enabled
  primary_user_assigned_identity = var.settings.primary_user_assigned_identity
  public_network_access          = var.settings.public_network_access
  tags                           = local.tags

  identity {
    type         = var.settings.identity.type
    identity_ids = length(local.managed_identities) > 0 ? local.managed_identities : null
  }

  dynamic "encryption" {
    for_each = var.settings.encryption == null ? [] : [var.settings.encryption]
    content {
      key_id                    = encryption.value.key_id
      key_vault_id              = encryption.value.key_vault_id
      user_assigned_identity_id = encryption.value.user_assigned_identity_id
    }
  }

  dynamic "managed_network" {
    for_each = var.settings.managed_network == null ? [] : [var.settings.managed_network]
    content {
      isolation_mode = managed_network.value.isolation_mode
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

resource "azurerm_ai_foundry_project" "project" {
  for_each                       = var.settings.projects
  name                           = azurecaf_name.project[each.key].result
  location                       = local.location
  ai_services_hub_id             = azurerm_ai_foundry.hub.id
  description                    = each.value.description
  friendly_name                  = each.value.friendly_name
  high_business_impact_enabled   = each.value.high_business_impact_enabled
  primary_user_assigned_identity = each.value.primary_user_assigned_identity
  tags                           = merge(local.tags, coalesce(each.value.tags, {}))

  dynamic "identity" {
    for_each = each.value.identity == null ? [] : [each.value.identity]
    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }
}
