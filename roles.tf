module "custom_roles" {
  source   = "./modules/roles/custom_roles"
  for_each = var.custom_role_definitions

  global_settings      = local.global_settings
  subscription_primary = data.azurerm_subscription.primary.id
  custom_role          = each.value
  assignable_scopes    = local.assignable_scopes[each.key]
}

#
# Roles assignments
#
# Require the modules output an rbac_id that is set to the principal_id
#

resource "azurerm_role_assignment" "for" {
  for_each = {
    for key, value in try(local.roles_to_process, {}) : key => value
    if contains(keys(local.services_roles), value.scope_resource_key)
  }

  principal_id         = each.value.object_id_resource_type == "object_ids" ? each.value.object_id_key_resource : each.value.object_id_lz_key == null ? local.services_roles[each.value.object_id_resource_type][var.current_landingzone_key][each.value.object_id_key_resource].rbac_id : local.services_roles[each.value.object_id_resource_type][each.value.object_id_lz_key][each.value.object_id_key_resource].rbac_id
  role_definition_id   = each.value.mode == "custom_role_mapping" ? module.custom_roles[each.value.role_definition_name].role_definition_resource_id : null
  role_definition_name = each.value.mode == "built_in_role_mapping" ? each.value.role_definition_name : null
  scope                = each.value.scope_lz_key == null ? local.services_roles[each.value.scope_resource_key][var.current_landingzone_key][each.value.scope_key_resource].id : local.services_roles[each.value.scope_resource_key][each.value.scope_lz_key][each.value.scope_key_resource].id
  condition_version    = try(each.value.condition, null) == null ? null : "2.0"
  condition            = try(each.value.condition, null)
}

resource "azurerm_role_assignment" "for_deferred" {
  for_each = {
    for key, value in try(local.roles_to_process, {}) : key => value
    if contains(keys(local.services_roles_deferred), value.scope_resource_key)
  }

  principal_id         = each.value.object_id_resource_type == "object_ids" ? each.value.object_id_key_resource : each.value.object_id_lz_key == null ? local.services_roles[each.value.object_id_resource_type][var.current_landingzone_key][each.value.object_id_key_resource].rbac_id : local.services_roles[each.value.object_id_resource_type][each.value.object_id_lz_key][each.value.object_id_key_resource].rbac_id
  role_definition_id   = each.value.mode == "custom_role_mapping" ? module.custom_roles[each.value.role_definition_name].role_definition_resource_id : null
  role_definition_name = each.value.mode == "built_in_role_mapping" ? each.value.role_definition_name : null
  scope                = each.value.scope_lz_key == null ? local.services_roles_deferred[each.value.scope_resource_key][var.current_landingzone_key][each.value.scope_key_resource].id : local.services_roles_deferred[each.value.scope_resource_key][each.value.scope_lz_key][each.value.scope_key_resource].id
  condition_version    = try(each.value.condition, null) == null ? null : "2.0"
  condition            = try(each.value.condition, null)
}

output "role_assignment_targets" {
  description = "Resolved principal and scope targets for generic role assignments."
  value = merge(
    {
      for key, value in local.roles_to_process : key => {
        principal_id = value.object_id_resource_type == "object_ids" ? value.object_id_key_resource : value.object_id_lz_key == null ? local.services_roles[value.object_id_resource_type][var.current_landingzone_key][value.object_id_key_resource].rbac_id : local.services_roles[value.object_id_resource_type][value.object_id_lz_key][value.object_id_key_resource].rbac_id
        scope        = value.scope_lz_key == null ? local.services_roles[value.scope_resource_key][var.current_landingzone_key][value.scope_key_resource].id : local.services_roles[value.scope_resource_key][value.scope_lz_key][value.scope_key_resource].id
      } if contains(keys(local.services_roles), value.scope_resource_key)
    },
    {
      for key, value in local.roles_to_process : key => {
        principal_id = value.object_id_resource_type == "object_ids" ? value.object_id_key_resource : value.object_id_lz_key == null ? local.services_roles[value.object_id_resource_type][var.current_landingzone_key][value.object_id_key_resource].rbac_id : local.services_roles[value.object_id_resource_type][value.object_id_lz_key][value.object_id_key_resource].rbac_id
        scope        = value.scope_lz_key == null ? local.services_roles_deferred[value.scope_resource_key][var.current_landingzone_key][value.scope_key_resource].id : local.services_roles_deferred[value.scope_resource_key][value.scope_lz_key][value.scope_key_resource].id
      } if contains(keys(local.services_roles_deferred), value.scope_resource_key)
    }
  )
}

resource "time_sleep" "azurerm_role_assignment_for" {
  depends_on = [azurerm_role_assignment.for]
  count = length(
    {
      for key, value in try(local.roles_to_process, {}) : key => value
      if contains(keys(local.services_roles), value.scope_resource_key)
    }
  ) > 0 ? 1 : 0

  # 2 mins timer on creation
  create_duration = "3m"
}

resource "time_sleep" "azurerm_role_assignment_for_deferred" {
  depends_on = [azurerm_role_assignment.for_deferred]
  count = length(
    {
      for key, value in try(local.roles_to_process, {}) : key => value
      if contains(keys(local.services_roles_deferred), value.scope_resource_key)
    }
  ) > 0 ? 1 : 0

  # 2 mins timer on creation
  create_duration = "2m"
}

data "azurerm_management_group" "level" {
  for_each = {
    for key, value in try(var.role_mapping.built_in_role_mapping.management_group, {}) : key => value
  }

  name = lower(each.key) == "root" ? data.azurerm_client_config.current.tenant_id : each.key
}

data "azurerm_key_vault_secret" "key_vault_secret" {
  depends_on = [
    module.dynamic_keyvault_secrets,
    time_sleep.azurerm_role_assignment_for
  ]
  for_each = {
    for key, value in try(var.role_mapping.built_in_role_mapping.dynamic_keyvault_secrets, {}) : key => value
  }
  key_vault_id = try(local.combined_objects_keyvaults[var.current_landingzone_key][each.value.keyvault_key].id, null)
  name         = try(local.security.dynamic_keyvault_secrets[each.value.keyvault_key][each.key].secret_name, null)
}

locals {

  aks_ingress_application_gateway_identities = tomap(
    {
      (var.current_landingzone_key) = {
        for key, value in try(module.aks_clusters, {}) :
        key => {
          rbac_id = value.addon_profile[0].ingress_application_gateway[0].ingress_application_gateway_identity[0].object_id
        } if can(value.addon_profile[0].ingress_application_gateway[0].ingress_application_gateway_identity[0].object_id)
      }
    }
  )

  management_groups = tomap(
    {
      (var.current_landingzone_key) = {
        for key, value in try(var.role_mapping.built_in_role_mapping.management_group, {}) :
        key => {
          id = data.azurerm_management_group.level[key].id
        }
      }
    }
  )

  dynamic_keyvault_secrets = tomap({
    (var.current_landingzone_key) = {
      for key, value in try(var.role_mapping.built_in_role_mapping.dynamic_keyvault_secrets, {}) :
      key => {
        id = data.azurerm_key_vault_secret.key_vault_secret[key].resource_versionless_id
      }
    }
  })

  # Nested objects that must be processed after the services_roles
  services_roles_deferred = {
    storage_containers          = local.combined_objects_storage_containers
    storage_account_file_shares = local.combined_objects_storage_account_file_shares
    dynamic_keyvault_secrets    = local.dynamic_keyvault_secrets
    cdn_frontdoor_profiles      = local.combined_objects_cdn_frontdoor_profiles
  }


  services_roles = {
    aks_clusters                               = local.combined_objects_aks_clusters
    aks_ingress_application_gateway_identities = local.aks_ingress_application_gateway_identities
    api_centers                                = local.combined_objects_api_centers
    api_management                             = local.combined_objects_api_management
    app_config                                 = local.combined_objects_app_config
    app_service_environments                   = local.combined_objects_app_service_environments
    app_service_environments_v3                = local.combined_objects_app_service_environments_v3
    linux_web_apps                             = local.combined_objects_linux_web_apps
    windows_web_apps                           = local.combined_objects_windows_web_apps
    linux_function_apps                        = local.combined_objects_linux_function_apps
    windows_function_apps                      = local.combined_objects_windows_function_apps
    application_gateway_platforms              = local.combined_objects_application_gateway_platforms
    application_gateways                       = local.combined_objects_application_gateways
    automations                                = local.combined_objects_automations
    availability_sets                          = local.combined_objects_availability_sets
    ai_services                                = local.combined_objects_ai_services
    azure_container_registries                 = local.combined_objects_azure_container_registries
    azuread_applications                       = local.combined_objects_azuread_applications
    azuread_apps                               = local.combined_objects_azuread_apps
    azuread_groups                             = local.combined_objects_azuread_groups
    azuread_service_principals                 = local.combined_objects_azuread_service_principals
    azuread_service_principal_names            = local.combined_objects_azuread_service_principal_names
    azurerm_firewalls                          = local.combined_objects_azurerm_firewalls
    backup_vaults                              = local.combined_objects_backup_vaults
    batch_accounts                             = local.combined_objects_batch_accounts
    cognitive_account_project                  = local.combined_objects_cognitive_account_projects
    cognitive_services_account                 = local.combined_objects_cognitive_services_accounts
    data_factory                               = local.combined_objects_data_factory
    databricks_workspaces                      = local.combined_objects_databricks_workspaces
    diagnostic_storage_accounts                = local.current_objects_diagnostic_storage_accounts
    dns_zones                                  = local.combined_objects_dns_zones
    event_hub_namespaces                       = local.combined_objects_event_hub_namespaces

    iot_hub                           = local.combined_objects_iot_hub
    iot_hub_dps                       = local.combined_objects_iot_hub_dps
    keyvaults                         = local.combined_objects_keyvaults
    kusto_clusters                    = local.combined_objects_kusto_clusters
    log_analytics                     = local.current_objects_log_analytics
    logic_app_standard                = local.combined_objects_logic_app_standard
    logged_in                         = local.logged_in
    machine_learning_compute_instance = module.machine_learning_compute_instance
    machine_learning_workspaces       = local.combined_objects_machine_learning
    managed_identities                = local.combined_objects_managed_identities
    management_group                  = local.management_groups
    monitor_action_groups             = local.combined_objects_monitor_action_groups
    mssql_databases                   = local.combined_objects_mssql_databases
    mssql_elastic_pools               = local.combined_objects_mssql_elastic_pools
    mssql_managed_databases           = local.combined_objects_mssql_managed_databases
    mssql_managed_instances           = local.combined_objects_mssql_managed_instances
    mssql_servers                     = local.combined_objects_mssql_servers
    maintenance_configuration         = local.combined_objects_maintenance_configuration
    mysql_flexible_servers            = local.combined_objects_mysql_flexible_servers
    network_watchers                  = local.combined_objects_network_watchers
    networking                        = local.combined_objects_networking
    # postgresql_flexible_servers       = local.combined_objects_postgresql_flexible_servers
    private_dns                       = local.combined_objects_private_dns
    proximity_placement_groups        = local.combined_objects_proximity_placement_groups
    public_ip_addresses               = local.combined_objects_public_ip_addresses
    purview_accounts                  = local.combined_objects_purview_accounts
    recovery_vaults                   = local.combined_objects_recovery_vaults
    resource_groups                   = local.combined_objects_resource_groups
    route_tables                      = local.combined_objects_route_tables
    search_services                   = local.combined_objects_search_services
    service_plans                     = local.combined_objects_service_plans
    servicebus_namespaces             = local.combined_objects_servicebus_namespaces
    servicebus_queues                 = local.combined_objects_servicebus_queues
    servicebus_topics                 = local.combined_objects_servicebus_topics
    storage_accounts                  = local.combined_objects_storage_accounts
    subscriptions                     = local.combined_objects_subscriptions
    synapse_workspaces                = local.combined_objects_synapse_workspaces
    virtual_subnets                   = local.combined_objects_virtual_subnets
    wvd_application_groups            = local.combined_objects_wvd_application_groups
    wvd_applications                  = local.combined_objects_wvd_applications
    wvd_host_pools                    = local.combined_objects_wvd_host_pools
    wvd_workspaces                    = local.combined_objects_wvd_workspaces
    application_insights              = local.combined_objects_application_insights
    container_app_environments        = local.combined_objects_container_app_environments
    cosmos_dbs                        = local.combined_objects_cosmos_dbs
    eventgrid_domains                 = local.combined_objects_eventgrid_domains
    eventgrid_topics                  = local.combined_objects_eventgrid_topics
    fabric_capacities                 = local.combined_objects_fabric_capacities
    grafana                           = local.combined_objects_grafana
    managed_redis                     = local.combined_objects_managed_redis
    monitor_private_link_scopes       = local.combined_objects_monitor_private_link_scopes
    network_managers                  = local.combined_objects_network_managers
    network_security_perimeters       = local.combined_objects_network_security_perimeters
    private_dns_resolvers             = local.combined_objects_private_dns_resolvers
    redis_caches                      = local.combined_objects_redis_caches
    signalr_services                  = local.combined_objects_signalr_services
    web_pubsubs                       = local.combined_objects_web_pubsubs
    container_app_jobs                = local.combined_objects_container_app_jobs
    monitor_data_collection_endpoints = local.combined_objects_monitor_data_collection_endpoints
    monitor_data_collection_rules     = local.combined_objects_monitor_data_collection_rules
    monitor_workspaces                = local.combined_objects_monitor_workspaces
    network_manager_ipam_pools        = local.combined_objects_network_manager_ipam_pools
    application_load_balancers        = local.combined_objects_application_load_balancers
    kubernetes_fleet_managers         = local.combined_objects_kubernetes_fleet_managers
    eventgrid_namespaces              = local.combined_objects_eventgrid_namespaces
    ai_foundry                        = local.combined_objects_ai_foundry
    keyvault_managed_hsms             = local.combined_objects_keyvault_managed_hsms
    virtual_desktop_scaling_plans     = local.combined_objects_virtual_desktop_scaling_plans
    function_app_flex_consumptions    = local.combined_objects_function_app_flex_consumptions
    data_protection_resource_guards   = local.combined_objects_data_protection_resource_guards
    email_communication_services      = local.combined_objects_email_communication_services
    dev_centers                       = local.combined_objects_dev_centers
  }

  current_objects_log_analytics = tomap(
    {
      (var.current_landingzone_key) = merge(local.combined_objects_log_analytics, local.combined_diagnostics.log_analytics)
    }
  )
  current_objects_diagnostic_storage_accounts = tomap(
    {
      (var.current_landingzone_key) = merge(local.combined_objects_diagnostic_storage_accounts, local.combined_diagnostics.storage_accounts)
    }
  )

  logged_in = tomap(
    {
      (var.current_landingzone_key) = {
        user = {
          rbac_id = local.client_config.logged_user_objectId
        }
        app = {
          rbac_id = local.client_config.logged_aad_app_objectId
        }
      }
    }
  )

  # Process assingnable_scopes and return a list with the object ids
  # assignment_type: can be any of the `local.services_roles` keys
  # attrs:
  #   id:     An object id provided as string - takes precedence over lz_key / key
  #   lz_key: Remote landingzone key
  #   key:    The resource key
  # example:
  # local.services_roles["resource_groups"]["LANDING_ZONE_KEY"]["RESOURCE_GROUP_KEY"].id
  assignable_scopes = {
    for k, v in try(var.custom_role_definitions, {}) : k => flatten([
      for assignment_type, attrs in try(v.assignable_scopes, {}) : [
        for attr in attrs : [
          try(attr.id, local.services_roles[assignment_type][try(attr.lz_key, var.current_landingzone_key)][attr.key].id)
        ]
      ]
    ])
  }

  roles_to_process = {
    for mapping in
    flatten(
      [                                                               # Variable
        for key_mode, all_role_mapping in var.role_mapping : [        #  built_in_role_mapping = {
          for key, role_mappings in all_role_mapping : [              #       aks_clusters = {
            for scope_key_resource, role_mapping in role_mappings : [ #         seacluster = {
              for role_definition_name, resources in role_mapping : [ #           "Azure Kubernetes Service Cluster Admin Role" = {
                for object_id_key, object_resources in resources : [  #             azuread_group_keys = {
                  for object_id_lz_keys, object_resource in object_resources : [
                    for object_id_key_resource in(can(object_resources.keys)) ? object_resources.keys : object_resource.keys :
                    {                                    # "seacluster_Azure_Kubernetes_Service_Cluster_Admin_Role_aks_admins" = {
                      mode                    = key_mode #   "mode" = "built_in_role_mapping"
                      scope_resource_key      = key
                      scope_lz_key            = try(role_mapping.lz_key, null)
                      scope_key_resource      = scope_key_resource
                      role_definition_name    = role_definition_name
                      object_id_resource_type = object_id_key
                      object_id_key_resource  = try(object_id_key_resource.key, object_id_key_resource) #   "object_id_key_resource" = "aks_admins"
                      object_id_lz_key        = can(object_resources.keys) ? try(object_resources.lz_key, null) : object_id_lz_keys
                      condition               = try(object_id_key_resource.condition, try(object_resources.condition, null))
                    }
                  ] if object_id_lz_keys != "lz_key"
                ] if object_id_key != "lz_key"
              ] if !contains(["lz_key", "keyvault_key"], role_definition_name)
            ]
          ]
        ]
      ]
    ) : format("%s_%s_%s_%s_%s", mapping.object_id_resource_type, mapping.scope_key_resource, replace(mapping.role_definition_name, " ", "_"), coalesce(mapping.object_id_lz_key, local.client_config.landingzone_key), mapping.object_id_key_resource) => mapping
  }
}

# The code transform this input format to
#   custom_role_mapping = {
#     subscription_keys = {
#       logged_in_subscription = {
#         "caf-launchpad-contributor" = {
#           azuread_group_keys = [
#             "keyvault_level0_rw", "keyvault_level1_rw", "keyvault_level2_rw", "keyvault_level3_rw", "keyvault_level4_rw",
#           ]
#           managed_identity_keys = [
#             "level0", "level1", "level2", "level3", "level4"
#           ]
#         }
#       }
#     }
#   }

#  built_in_role_mapping = {
#       aks_clusters = {
#         seacluster = {
#           "Azure Kubernetes Service Cluster Admin Role" = {
#             azuread_group_keys = {
#               keys = [ "aks_admins" ]
#             }
#             managed_identity_keys = {
#               keys = [ "jumpbox" ]
#             }
#           }
#         }
#       }
#       azure_container_registries = {
#         acr1 = {
#           "AcrPull" = {
#             aks_cluster_keys = {
#               keys = [ "seacluster" ]
#             }
#           }
#         }
#       }
#       storage_accounts = {
#         scripts_region1 = {
#           "Storage Blob Data Contributor" = {
#             logged_in = {
#               keys = [ "user" ]
#             }
#             managed_identities = {
#               lz_key = "launchpad"
#               keys = [ "level0", "level1" ]
#             }
#           }
#         }
#       }
#     }
# ......

## Generates a transformed structure for azurerm_role_assignment to process
# built_in_roles = {
# "acr1_AcrPull_seacluster" = {
#   "mode" = "built_in_role_mapping"
#   "object_id_key_resource" = "seacluster"
#   "object_id_resource_type" = "aks_cluster_keys"
#   "role_definition_name" = "AcrPull"
#   "scope_key_resource" = "acr1"
#   "scope_resource_key" = "azure_container_registries"
# }
# "scripts_region1_Storage_Blob_Data_Contributor_level0" = {
#   "lz_key" = "launchpad"
#   "mode" = "built_in_role_mapping"
#   "object_id_key_resource" = "level0"
#   "object_id_resource_type" = "managed_identities"
#   "role_definition_name" = "Storage Blob Data Contributor"
#   "scope_key_resource" = "scripts_region1"
#   "scope_resource_key" = "storage_accounts"
# }
# "scripts_region1_Storage_Blob_Data_Contributor_level1" = {
#   "lz_key" = "launchpad"
#   "mode" = "built_in_role_mapping"
#   "object_id_key_resource" = "level1"
#   "object_id_resource_type" = "managed_identities"
#   "role_definition_name" = "Storage Blob Data Contributor"
#   "scope_key_resource" = "scripts_region1"
#   "scope_resource_key" = "storage_accounts"
# }
# "scripts_region1_Storage_Blob_Data_Contributor_user" = {
#   "mode" = "built_in_role_mapping"
#   "object_id_key_resource" = "user"
#   "object_id_resource_type" = "logged_in"
#   "role_definition_name" = "Storage Blob Data Contributor"
#   "scope_key_resource" = "scripts_region1"
#   "scope_resource_key" = "storage_accounts"
# }
# "seacluster_Azure_Kubernetes_Service_Cluster_Admin_Role_aks_admins" = {
#   "mode" = "built_in_role_mapping"
#   "object_id_key_resource" = "aks_admins"
#   "object_id_resource_type" = "azuread_group_keys"
#   "role_definition_name" = "Azure Kubernetes Service Cluster Admin Role"
#   "scope_key_resource" = "seacluster"
#   "scope_resource_key" = "aks_clusters"
# }
# "seacluster_Azure_Kubernetes_Service_Cluster_Admin_Role_jumpbox" = {
#   "mode" = "built_in_role_mapping"
#   "object_id_key_resource" = "jumpbox"
#   "object_id_resource_type" = "managed_identity_keys"
#   "role_definition_name" = "Azure Kubernetes Service Cluster Admin Role"
#   "scope_key_resource" = "seacluster"
#   "scope_resource_key" = "aks_clusters"
# }
# .......
