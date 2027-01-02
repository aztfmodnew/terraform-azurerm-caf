module "dev_centers" {
  source   = "./modules/compute/dev_center"
  for_each = local.compute.dev_centers

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    managed_identities     = local.combined_objects_managed_identities
    vnets                  = local.combined_objects_vnets
    virtual_subnets        = local.combined_objects_virtual_subnets
    shared_image_galleries = local.combined_objects_shared_image_galleries
  }
}

output "dev_centers" {
  value = module.dev_centers
}
