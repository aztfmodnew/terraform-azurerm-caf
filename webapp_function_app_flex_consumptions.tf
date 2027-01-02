module "function_app_flex_consumptions" {
  source   = "./modules/webapps/function_app_flex_consumption"
  for_each = local.webapp.function_app_flex_consumptions

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    service_plans      = local.combined_objects_service_plans
    vnets              = local.combined_objects_vnets
    virtual_subnets    = local.combined_objects_virtual_subnets
    managed_identities = local.combined_objects_managed_identities
    diagnostics        = local.combined_diagnostics
  }
}

output "function_app_flex_consumptions" {
  value = module.function_app_flex_consumptions
}
