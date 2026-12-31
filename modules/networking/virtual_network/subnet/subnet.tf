resource "azurecaf_name" "subnet" {

  name          = var.name
  resource_type = "azurerm_subnet"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = (var.name == "AzureBastionSubnet") || (var.name == "AzureFirewallSubnet") || (var.name == "GatewaySubnet") || (var.name == "RouteServerSubnet") || (var.name == "AzureFirewallManagementSubnet") ? true : var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_subnet" "subnet" {

  name                                          = azurecaf_name.subnet.result
  resource_group_name                           = var.resource_group_name
  virtual_network_name                          = var.virtual_network_name
  address_prefixes                              = length(try(var.address_prefixes, [])) > 0 ? var.address_prefixes : null
  service_endpoint_policy_ids                   = local.service_endpoint_policy_ids
  private_endpoint_network_policies             = try(var.private_endpoint_network_policies, null)
  private_link_service_network_policies_enabled = try(var.private_link_service_network_policies_enabled, null)
  default_outbound_access_enabled               = try(var.default_outbound_access_enabled, false)
  sharing_scope                                 = try(var.settings.sharing_scope, null)

  dynamic "ip_address_pool" {
    for_each = try(var.settings.ip_address_pool, null) == null ? [] : [var.settings.ip_address_pool]

    content {
      id                     = ip_address_pool.value.id
      number_of_ip_addresses = tostring(ip_address_pool.value.number_of_ip_addresses)
    }
  }

  dynamic "service_endpoint" {
    for_each = var.service_endpoints

    content {
      service = service_endpoint.value
    }
  }

  dynamic "delegation" {
    for_each = try(var.settings.delegation, null) == null ? [] : [1]

    content {
      name = var.settings.delegation.name

      service_delegation {
        name    = var.settings.delegation.service_delegation
        actions = lookup(var.settings.delegation, "actions", null)
      }
    }
  }

  lifecycle {
    ignore_changes = [name]
  }

}