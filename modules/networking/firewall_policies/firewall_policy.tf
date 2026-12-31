resource "azurecaf_name" "fwpol" {
  name          = var.settings.name
  resource_type = "azurerm_firewall_network_rule_collection"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

# Add a null_resource to track it the firewall is in FirewallPolicyUpdateNotAllowedWhenUpdatingOrDeleting
# Add var.settings in the trigger

resource "azurerm_firewall_policy" "fwpol" {
  name                              = azurecaf_name.fwpol.result
  resource_group_name               = local.resource_group_name
  location                          = local.location
  sku                               = try(var.settings.sku, null)
  private_ip_ranges                 = try(var.settings.private_ip_ranges, null)
  auto_learn_private_ranges_enabled = try(var.settings.auto_learn_private_ranges_enabled, null)
  sql_redirect_allowed              = try(var.settings.sql_redirect_allowed, null)
  base_policy_id                    = var.base_policy_id
  threat_intelligence_mode          = try(var.settings.threat_intelligence_mode, "Alert")
  tags                              = local.tags

  dynamic "dns" {
    for_each = try(var.settings.dns, null) == null ? [] : [1]

    content {
      servers       = try(var.settings.dns.servers, null)
      proxy_enabled = try(var.settings.dns.proxy_enabled, false)
    }
  }

  dynamic "explicit_proxy" {
    for_each = try(var.settings.explicit_proxy, null) == null ? [] : [var.settings.explicit_proxy]

    content {
      enabled         = try(explicit_proxy.value.enabled, null)
      http_port       = try(explicit_proxy.value.http_port, null)
      https_port      = try(explicit_proxy.value.https_port, null)
      enable_pac_file = try(explicit_proxy.value.enable_pac_file, null)
      pac_file_port   = try(explicit_proxy.value.pac_file_port, null)
      pac_file        = try(explicit_proxy.value.pac_file, null)
    }
  }

  dynamic "identity" {
    for_each = try(var.settings.identity, null) == null ? [] : [var.settings.identity]

    content {
      type         = identity.value.type
      identity_ids = try(identity.value.identity_ids, null)
    }
  }

  dynamic "insights" {
    for_each = try(var.settings.insights, null) == null ? [] : [var.settings.insights]

    content {
      enabled                            = insights.value.enabled
      default_log_analytics_workspace_id = insights.value.default_log_analytics_workspace_id
      retention_in_days                  = try(insights.value.retention_in_days, null)

      dynamic "log_analytics_workspace" {
        for_each = try(insights.value.log_analytics_workspace, [])

        content {
          id                = log_analytics_workspace.value.id
          firewall_location = log_analytics_workspace.value.firewall_location
        }
      }
    }
  }

  dynamic "tls_certificate" {
    for_each = try(var.settings.tls_certificate, null) == null ? [] : [var.settings.tls_certificate]

    content {
      key_vault_secret_id = tls_certificate.value.key_vault_secret_id
      name                = tls_certificate.value.name
    }
  }

  dynamic "threat_intelligence_allowlist" {
    for_each = try(var.settings.threat_intelligence_allowlist, null) == null ? [] : [1]

    content {
      ip_addresses = try(var.settings.threat_intelligence_allowlist.ip_addresses, null)
      fqdns        = try(var.settings.threat_intelligence_allowlist.fqdns, null)
    }
  }

  dynamic "intrusion_detection" {
    for_each = try(var.settings.intrusion_detection, null) == null ? [] : [1]

    content {
      mode = try(var.settings.intrusion_detection.mode, "Off")

      dynamic "signature_overrides" {
        for_each = try(var.settings.intrusion_detection.signature_overrides, {})

        content {
          id    = try(signature_overrides.value.id, null)
          state = try(signature_overrides.value.state, null)
        }
      }
      dynamic "traffic_bypass" {
        for_each = try(var.settings.intrusion_detection.traffic_bypass, {})

        content {
          name                  = traffic_bypass.value.name
          protocol              = traffic_bypass.value.protocol
          description           = try(traffic_bypass.value.description, null)
          destination_addresses = try(traffic_bypass.value.destination_addresses, null)
          destination_ip_groups = try(traffic_bypass.value.destination_ip_groups, null)
          destination_ports     = try(traffic_bypass.value.destination_ports, null)
          source_addresses      = try(traffic_bypass.value.source_addresses, null)
          source_ip_groups      = try(traffic_bypass.value.source_ip_groups, null)

        }
      }
    }
  }
}