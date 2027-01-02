module "virtual_desktop_scaling_plans" {
  source   = "./modules/compute/virtual_desktop_scaling_plan"
  for_each = local.compute.virtual_desktop_scaling_plans

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    wvd_host_pools = local.combined_objects_wvd_host_pools
  }
}

output "virtual_desktop_scaling_plans" {
  value = module.virtual_desktop_scaling_plans
}
