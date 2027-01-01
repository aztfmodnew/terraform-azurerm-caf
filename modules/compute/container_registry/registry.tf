resource "azurecaf_name" "acr" {
  name          = var.name
  resource_type = "azurerm_container_registry"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_container_registry" "acr" {
  name                                         = azurecaf_name.acr.result
  resource_group_name                          = local.resource_group_name
  location                                     = local.location
  sku                                          = var.sku
  admin_enabled                                = var.admin_enabled
  tags                                         = local.tags
  public_network_access_enabled                = var.public_network_access_enabled
  zone_redundancy_enabled                      = try(var.settings.zone_redundancy_enabled, null)
  export_policy_enabled                        = try(var.settings.export_policy_enabled, null)
  quarantine_policy_enabled                    = try(var.settings.quarantine_policy_enabled, null)
  anonymous_pull_enabled                       = try(var.settings.anonymous_pull_enabled, null)
  data_endpoint_enabled                        = try(var.settings.data_endpoint_enabled, null)
  network_rule_bypass_option                   = try(var.settings.network_rule_bypass_option, null)
  network_rule_bypass_for_tasks_enabled        = try(var.settings.network_rule_bypass_for_tasks_enabled, null)
  azuread_authentication_as_arm_policy_enabled = try(var.settings.azuread_authentication_as_arm_policy_enabled, null)
  role_assignment_mode                         = try(var.settings.role_assignment_mode, null)
  retention_policy_in_days                     = try(var.settings.retention_policy_in_days, null)
  encryption                                   = try(var.settings.encryption, null) == null ? null : try(tolist(var.settings.encryption), [var.settings.encryption])

  dynamic "identity" {
    for_each = try(var.settings.identity, null) == null ? [] : [var.settings.identity]

    content {
      type         = identity.value.type
      identity_ids = length(local.managed_identities) > 0 ? local.managed_identities : null
    }
  }

  dynamic "network_rule_set" {
    for_each = try(var.network_rule_set, {})

    content {
      default_action = try(network_rule_set.value.default_action, "Allow")

      dynamic "ip_rule" {
        for_each = try(network_rule_set.value.ip_rules, {})

        content {
          action   = "Allow"
          ip_range = ip_rule.value.ip_range
        }
      }
    }
  }

  dynamic "georeplications" {
    for_each = try(var.georeplications, {})

    content {
      location                        = var.global_settings.regions[georeplications.key]
      tags                            = try(georeplications.value.tags)
      global_endpoint_routing_enabled = try(georeplications.value.global_endpoint_routing_enabled, false)
    }
  }
}
