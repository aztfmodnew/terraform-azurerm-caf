module "email_communication_services" {
  source   = "./modules/communication/email_communication_service"
  for_each = local.communication.email_communication_services

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    communication_services = local.combined_objects_communication_services
  }
}

output "email_communication_services" {
  value = module.email_communication_services
}
