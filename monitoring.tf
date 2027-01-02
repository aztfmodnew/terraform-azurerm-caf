module "service_health_alerts" {
  source              = "./modules/monitoring/service_health_alerts"
  for_each            = local.shared_services.monitoring
  global_settings     = local.global_settings
  settings            = each.value
  location            = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group_name = can(each.value.resource_group.name) || can(each.value.resource_group_name) ? try(each.value.resource_group.name, each.value.resource_group_name) : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)].name

}

module "monitor_metric_alert" {
  source   = "./modules/monitoring/monitor_metric_alert"
  for_each = local.shared_services.monitor_metric_alert

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value

  resource_group_name = can(each.value.resource_group.name) || can(each.value.resource_group_name) ? try(each.value.resource_group.name, each.value.resource_group_name) : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)].name

  remote_objects = local.remote_objects
}
output "monitor_metric_alert" {
  value = module.monitor_metric_alert
}

module "monitor_activity_log_alert" {
  source   = "./modules/monitoring/monitor_activity_log_alert"
  for_each = local.shared_services.monitor_activity_log_alert

  global_settings     = local.global_settings
  client_config       = local.client_config
  settings            = each.value
  location            = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group_name = can(each.value.resource_group.name) || can(each.value.resource_group_name) ? try(each.value.resource_group.name, each.value.resource_group_name) : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)].name

  remote_objects = local.remote_objects
}
output "monitor_activity_log_alert" {
  value = module.monitor_activity_log_alert
}

module "monitor_private_link_scopes" {
  source   = "./modules/monitoring/private_link_scope"
  for_each = local.shared_services.monitor_private_link_scopes

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  remote_objects = {
    resource_groups      = local.combined_objects_resource_groups
    log_analytics        = local.combined_objects_log_analytics
    application_insights = local.combined_objects_application_insights
    vnets                = local.combined_objects_vnets
    virtual_subnets      = local.combined_objects_virtual_subnets
    private_dns          = local.combined_objects_private_dns
  }
}

output "monitor_private_link_scopes" {
  value = module.monitor_private_link_scopes
}

module "monitor_data_collection_endpoints" {
  source   = "./modules/monitoring/monitor_data_collection_endpoint"
  for_each = local.shared_services.monitor_data_collection_endpoints

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
}

output "monitor_data_collection_endpoints" {
  value = module.monitor_data_collection_endpoints
}

module "monitor_workspaces" {
  source   = "./modules/monitoring/monitor_workspace"
  for_each = local.shared_services.monitor_workspaces

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
}

output "monitor_workspaces" {
  value = module.monitor_workspaces
}

module "monitor_data_collection_rules" {
  source   = "./modules/monitoring/monitor_data_collection_rule"
  for_each = local.shared_services.monitor_data_collection_rules

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    managed_identities                = local.combined_objects_managed_identities
    monitor_data_collection_endpoints = local.combined_objects_monitor_data_collection_endpoints
    log_analytics                     = local.combined_objects_log_analytics
    monitor_workspaces                = local.combined_objects_monitor_workspaces
    event_hubs                        = local.combined_objects_event_hubs
    storage_accounts                  = local.combined_objects_storage_accounts
  }
}

output "monitor_data_collection_rules" {
  value = module.monitor_data_collection_rules
}

module "monitor_data_collection_rule_associations" {
  source   = "./modules/monitoring/monitor_data_collection_rule_association"
  for_each = local.shared_services.monitor_data_collection_rule_associations

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  remote_objects = {
    monitor_data_collection_rules     = local.combined_objects_monitor_data_collection_rules
    monitor_data_collection_endpoints = local.combined_objects_monitor_data_collection_endpoints
  }
}

output "monitor_data_collection_rule_associations" {
  value = module.monitor_data_collection_rule_associations
}
