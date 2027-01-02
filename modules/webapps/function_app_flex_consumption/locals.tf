locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags                = merge(var.base_tags ? try(var.global_settings.tags, {}) : {}, var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  location            = coalesce(var.location, try(var.resource_group.location, null))
  resource_group_name = coalesce(var.resource_group_name, try(var.resource_group.name, null))

  service_plan_id = coalesce(
    var.settings.service_plan_id,
    try(var.remote_objects.service_plans[coalesce(var.settings.service_plan_lz_key, try(var.client_config.landingzone_key, null))][var.settings.service_plan_key].id, null)
  )

  virtual_network_subnet_id = try(coalesce(
    var.settings.virtual_network_subnet_id,
    try(var.remote_objects.vnets[coalesce(var.settings.vnet_lz_key, try(var.client_config.landingzone_key, null))][var.settings.vnet_key].subnets[var.settings.subnet_key].id, null),
    try(var.remote_objects.virtual_subnets[coalesce(var.settings.vnet_lz_key, try(var.client_config.landingzone_key, null))][var.settings.subnet_key].id, null)
  ), null)
}
