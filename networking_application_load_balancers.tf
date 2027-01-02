module "application_load_balancers" {
  source   = "./modules/networking/application_load_balancer"
  for_each = local.networking.application_load_balancers

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    vnets                            = local.combined_objects_vnets
    virtual_subnets                  = local.combined_objects_virtual_subnets
    application_gateway_waf_policies = local.combined_objects_application_gateway_waf_policies
    diagnostics                      = local.combined_diagnostics
  }
}

output "application_load_balancers" {
  value = module.application_load_balancers
}
