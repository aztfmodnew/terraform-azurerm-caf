resource "azurerm_dev_center" "dc" {
  name                              = azurecaf_name.dev_center.result
  resource_group_name               = local.resource_group_name
  location                          = local.location
  project_catalog_item_sync_enabled = var.settings.project_catalog_item_sync_enabled
  tags                              = local.tags

  dynamic "identity" {
    for_each = var.settings.identity == null ? [] : [var.settings.identity]
    content {
      type         = identity.value.type
      identity_ids = length(local.managed_identities) > 0 ? local.managed_identities : null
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

resource "azurerm_dev_center_network_connection" "nc" {
  for_each            = var.settings.network_connections
  name                = azurecaf_name.network_connection[each.key].result
  resource_group_name = local.resource_group_name
  location            = local.location
  domain_join_type    = each.value.domain_join_type
  subnet_id = coalesce(
    each.value.subnet_id,
    try(var.remote_objects.vnets[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.vnet_key].subnets[each.value.subnet_key].id, null),
    try(var.remote_objects.virtual_subnets[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.subnet_key].id, null)
  )
  domain_name       = each.value.domain_name
  domain_username   = each.value.domain_username
  domain_password   = each.value.domain_password
  organization_unit = each.value.organization_unit
  tags              = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_dev_center_attached_network" "attached" {
  for_each      = var.settings.attached_networks
  name          = azurecaf_name.attached_network[each.key].result
  dev_center_id = azurerm_dev_center.dc.id
  network_connection_id = coalesce(
    each.value.network_connection_id,
    try(azurerm_dev_center_network_connection.nc[each.value.network_connection_key].id, null)
  )
}

resource "azurerm_dev_center_catalog" "catalog" {
  for_each            = var.settings.catalogs
  name                = azurecaf_name.catalog[each.key].result
  resource_group_name = local.resource_group_name
  dev_center_id       = azurerm_dev_center.dc.id

  dynamic "catalog_github" {
    for_each = each.value.catalog_github == null ? [] : [each.value.catalog_github]
    content {
      branch            = catalog_github.value.branch
      key_vault_key_url = catalog_github.value.key_vault_key_url
      path              = catalog_github.value.path
      uri               = catalog_github.value.uri
    }
  }

  dynamic "catalog_adogit" {
    for_each = each.value.catalog_adogit == null ? [] : [each.value.catalog_adogit]
    content {
      branch            = catalog_adogit.value.branch
      key_vault_key_url = catalog_adogit.value.key_vault_key_url
      path              = catalog_adogit.value.path
      uri               = catalog_adogit.value.uri
    }
  }
}

resource "azurerm_dev_center_dev_box_definition" "dev_box" {
  for_each                  = var.settings.dev_box_definitions
  name                      = azurecaf_name.dev_box_definition[each.key].result
  location                  = local.location
  dev_center_id             = azurerm_dev_center.dc.id
  image_reference_id        = each.value.image_reference_id
  sku_name                  = each.value.sku_name
  hibernate_support_enabled = each.value.hibernate_support_enabled
  tags                      = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_dev_center_environment_type" "env_type" {
  for_each      = var.settings.environment_types
  name          = azurecaf_name.environment_type[each.key].result
  dev_center_id = azurerm_dev_center.dc.id
  tags          = merge(local.tags, coalesce(each.value.tags, {}))
}

resource "azurerm_dev_center_gallery" "gallery" {
  for_each      = var.settings.galleries
  name          = azurecaf_name.gallery[each.key].result
  dev_center_id = azurerm_dev_center.dc.id
  shared_gallery_id = coalesce(
    each.value.shared_gallery_id,
    try(var.remote_objects.shared_image_galleries[coalesce(each.value.lz_key, try(var.client_config.landingzone_key, null))][each.value.gallery_key].id, null)
  )
}

resource "azurerm_dev_center_project" "project" {
  for_each                   = var.settings.projects
  name                       = azurecaf_name.project[each.key].result
  resource_group_name        = local.resource_group_name
  location                   = local.location
  dev_center_id              = azurerm_dev_center.dc.id
  description                = each.value.description
  maximum_dev_boxes_per_user = each.value.maximum_dev_boxes_per_user
  tags                       = merge(local.tags, coalesce(each.value.tags, {}))

  dynamic "identity" {
    for_each = each.value.identity == null ? [] : [each.value.identity]
    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }
}

resource "azurerm_dev_center_project_environment_type" "project_env_type" {
  for_each = var.settings.project_environment_types
  name = coalesce(
    each.value.name,
    try(azurerm_dev_center_environment_type.env_type[each.value.environment_type_key].name, null)
  )
  location                      = local.location
  dev_center_project_id         = azurerm_dev_center_project.project[each.value.project_key].id
  deployment_target_id          = each.value.deployment_target_id
  creator_role_assignment_roles = each.value.creator_role_assignment_roles
  tags                          = merge(local.tags, coalesce(each.value.tags, {}))

  identity {
    type         = each.value.identity.type
    identity_ids = each.value.identity.identity_ids
  }

  dynamic "user_role_assignment" {
    for_each = each.value.user_role_assignment
    content {
      user_id = user_role_assignment.value.user_id
      roles   = user_role_assignment.value.roles
    }
  }
}

resource "azurerm_dev_center_project_pool" "pool" {
  for_each              = var.settings.project_pools
  name                  = azurecaf_name.project_pool[each.key].result
  location              = local.location
  dev_center_project_id = azurerm_dev_center_project.project[each.value.project_key].id
  dev_box_definition_name = coalesce(
    each.value.dev_box_definition_name,
    try(azurerm_dev_center_dev_box_definition.dev_box[each.value.dev_box_definition_key].name, null)
  )
  dev_center_attached_network_name = coalesce(
    each.value.dev_center_attached_network_name,
    try(azurerm_dev_center_attached_network.attached[each.value.attached_network_key].name, null)
  )
  local_administrator_enabled             = each.value.local_administrator_enabled
  single_sign_on_enabled                  = each.value.single_sign_on_enabled
  stop_on_disconnect_grace_period_minutes = each.value.stop_on_disconnect_grace_period_minutes
  managed_virtual_network_regions         = each.value.managed_virtual_network_regions
  tags                                    = merge(local.tags, coalesce(each.value.tags, {}))
}
