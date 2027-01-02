module "kubernetes_fleet_managers" {
  source   = "./modules/compute/kubernetes_fleet_manager"
  for_each = local.compute.kubernetes_fleet_managers

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    aks_clusters = local.combined_objects_aks_clusters
  }
}

output "kubernetes_fleet_managers" {
  value = module.kubernetes_fleet_managers
}
