module "container_app_jobs" {
  source   = "./modules/compute/container_app_job"
  for_each = local.compute.container_app_jobs

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    managed_identities         = local.combined_objects_managed_identities
    container_app_environments = local.combined_objects_container_app_environments
  }
}

output "container_app_jobs" {
  value = module.container_app_jobs
}
