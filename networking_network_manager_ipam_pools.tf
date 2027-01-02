module "network_manager_ipam_pools" {
  source   = "./modules/networking/network_manager_ipam_pool"
  for_each = local.networking.network_manager_ipam_pools

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : try(local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location, local.global_settings.regions[local.global_settings.default_region])
  resource_group  = try(local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)], null)
  remote_objects = {
    network_managers = local.combined_objects_network_managers
  }
}

output "network_manager_ipam_pools" {
  value = module.network_manager_ipam_pools
}
