resource "random_string" "prefix" {
  count   = try(var.global_settings.prefix, null) == null ? 1 : 0
  length  = 4
  special = false
  upper   = false
  numeric = false
}

resource "random_string" "suffix" {
  count   = try(var.global_settings.suffix, null) == null ? 1 : 0
  length  = 4
  special = false
  upper   = false
  numeric = false
}

locals {
  analytics = {
    fabric_capacities = try(var.analytics.fabric_capacities, {})
  }
  aadb2c = {
    aadb2c_directory = try(var.aadb2c.aadb2c_directory, {})
  }

  cache = {
    managed_redis = try(var.cache.managed_redis, {})
  }

  azuread = {
    azuread_administrative_unit_members = try(var.azuread.azuread_administrative_unit_members, {})
    azuread_administrative_units        = try(var.azuread.azuread_administrative_units, {})
    azuread_api_permissions             = try(var.azuread.azuread_api_permissions, {})
    azuread_applications                = try(var.azuread.azuread_applications, {})
    azuread_apps                        = try(var.azuread.azuread_apps, {})
    azuread_credential_policies         = try(var.azuread.azuread_credential_policies, {})
    azuread_credentials                 = try(var.azuread.azuread_credentials, {})
    azuread_groups                      = try(var.azuread.azuread_groups, {})
    azuread_groups_membership           = try(var.azuread.azuread_groups_membership, {})
    azuread_roles                       = try(var.azuread.azuread_roles, {})
    azuread_service_principal_passwords = try(var.azuread.azuread_service_principal_passwords, {})
    azuread_service_principals          = try(var.azuread.azuread_service_principals, {})
    azuread_service_principal_names     = try(var.azuread.azuread_service_principal_names, {})
    azuread_users                       = try(var.azuread.azuread_users, {})
  }

  cdn = {
    cdn_frontdoor_profiles = try(var.cdn.cdn_frontdoor_profiles, {})
  }


  client_config = var.client_config == {} ? {
    client_id               = data.azuread_client_config.current.client_id
    landingzone_key         = var.current_landingzone_key
    logged_aad_app_objectId = local.object_id
    logged_user_objectId    = local.object_id
    object_id               = local.object_id
    subscription_id         = data.azurerm_client_config.current.subscription_id
    tenant_id               = data.azurerm_client_config.current.tenant_id
  } : tomap(var.client_config)

  cloud = merge({
    acrLoginServerEndpoint                      = try(var.cloud.acrLoginServerEndpoint, {})
    attestationEndpoint                         = try(var.cloud.attestationEndpoint, {})
    azureDatalakeAnalyticsCatalogAndJobEndpoint = try(var.cloud.azureDatalakeAnalyticsCatalogAndJobEndpoint, {})
    azureDatalakeStoreFileSystemEndpoint        = try(var.cloud.azureDatalakeStoreFileSystemEndpoint, {})
    keyvaultDns                                 = try(var.cloud.keyvaultDns, {})
    mhsmDns                                     = try(var.cloud.mhsmDns, {})
    mysqlServerEndpoint                         = try(var.cloud.mysqlServerEndpoint, {})
    postgresqlServerEndpoint                    = try(var.cloud.postgresqlServerEndpoint, {})
    sqlServerHostname                           = try(var.cloud.sqlServerHostname, {})
    storageEndpoint                             = try(var.cloud.storageEndpoint, {})
    storageSyncEndpoint                         = try(var.cloud.storageSyncEndpoint, {})
    synapseAnalyticsEndpoint                    = try(var.cloud.synapseAnalyticsEndpoint, {})
    communicationEndpoint                       = try(var.cloud.communicationEndpoint, {})
    cosmosdbEndpoint                            = try(var.cloud.cosmosdbEndpoint, {})
    cognitiveServicesEndpoint                   = try(var.cloud.cognitiveServicesEndpoint, {})
    containerAppsEndpoint                       = try(var.cloud.containerAppsEndpoint, {})
    eventgridEndpoint                           = try(var.cloud.eventgridEndpoint, {})
    iotCentralEndpoint                          = try(var.cloud.iotCentralEndpoint, {})
    iotHubEndpoint                              = try(var.cloud.iotHubEndpoint, {})
    iotDpsEndpoint                              = try(var.cloud.iotDpsEndpoint, {})
    kustoEndpoint                               = try(var.cloud.kustoEndpoint, {})
    mapsEndpoint                                = try(var.cloud.mapsEndpoint, {})
    powerbiEndpoint                             = try(var.cloud.powerbiEndpoint, {})
    purviewEndpoint                             = try(var.cloud.purviewEndpoint, {})
    redisCacheHostname                          = try(var.cloud.redisCacheHostname, {})
    searchServiceEndpoint                       = try(var.cloud.searchServiceEndpoint, {})
    servicebusEndpoint                          = try(var.cloud.servicebusEndpoint, {})
    signalrEndpoint                             = try(var.cloud.signalrEndpoint, {})
    trafficManagerEndpoint                      = try(var.cloud.trafficManagerEndpoint, {})
    webPubsubEndpoint                           = try(var.cloud.webPubsubEndpoint, {})
    digitalTwinsEndpoint                        = try(var.cloud.digitalTwinsEndpoint, {})
    activeDirectory                             = try(var.cloud.activeDirectory, {})
    activeDirectoryDataLakeResourceId           = try(var.cloud.activeDirectoryDataLakeResourceId, {})
    activeDirectoryGraphResourceId              = try(var.cloud.activeDirectoryGraphResourceId, {})
    activeDirectoryResourceId                   = try(var.cloud.activeDirectoryResourceId, {})
    appInsightsResourceId                       = try(var.cloud.appInsightsResourceId, {})
    appInsightsTelemetryChannelResourceId       = try(var.cloud.appInsightsTelemetryChannelResourceId, {})
    attestationResourceId                       = try(var.cloud.attestationResourceId, {})
    azmirrorStorageAccountResourceId            = try(var.cloud.azmirrorStorageAccountResourceId, {})
    batchResourceId                             = try(var.cloud.batchResourceId, {})
    gallery                                     = try(var.cloud.gallery, {})
    logAnalyticsResourceId                      = try(var.cloud.logAnalyticsResourceId, {})
    management                                  = try(var.cloud.management, {})
    mediaResourceId                             = try(var.cloud.mediaResourceId, {})
    microsoftGraphResourceId                    = try(var.cloud.microsoftGraphResourceId, {})
    ossrdbmsResourceId                          = try(var.cloud.ossrdbmsResourceId, {})
    portal                                      = try(var.cloud.portal, {})
    resourceManager                             = try(var.cloud.resourceManager, {})
    sqlManagement                               = try(var.cloud.sqlManagement, {})
    synapseAnalyticsResourceId                  = try(var.cloud.synapseAnalyticsResourceId, {})
    vmImageAliasDoc                             = try(var.cloud.vmImageAliasDoc, {})
  }, var.cloud)

  compute = {
    aks_clusters                           = try(var.compute.aks_clusters, {})
    kubernetes_fleet_managers              = try(var.compute.kubernetes_fleet_managers, {})
    aro_clusters                           = try(var.compute.aro_clusters, {})
    availability_sets                      = try(var.compute.availability_sets, {})
    azure_container_registries             = try(var.compute.azure_container_registries, {})
    container_registry_cache_rules         = try(var.compute.container_registry_cache_rules, {})
    bastion_hosts                          = try(var.compute.bastion_hosts, {})
    batch_accounts                         = try(var.compute.batch_accounts, {})
    batch_applications                     = try(var.compute.batch_applications, {})
    batch_jobs                             = try(var.compute.batch_jobs, {})
    batch_pools                            = try(var.compute.batch_pools, {})
    container_apps                         = try(var.compute.container_apps, {})
    container_app_jobs                     = try(var.compute.container_app_jobs, {})
    container_app_dapr_components          = try(var.compute.container_app_dapr_components, {})
    container_app_environments             = try(var.compute.container_app_environments, {})
    container_app_environment_certificates = try(var.compute.container_app_environment_certificates, {})
    container_app_environment_storages     = try(var.compute.container_app_environment_storages, {})
    container_groups                       = try(var.compute.container_groups, {})
    dedicated_hosts                        = try(var.compute.dedicated_hosts, {})
    dedicated_host_groups                  = try(var.compute.dedicated_host_groups, {})
    machine_learning_compute_instance      = try(var.compute.machine_learning_compute_instance, {})
    proximity_placement_groups             = try(var.compute.proximity_placement_groups, {})
    vmware_clusters                        = try(var.compute.vmware_clusters, {})
    vmware_private_clouds                  = try(var.compute.vmware_private_clouds, {})
    vmware_express_route_authorizations    = try(var.compute.vmware_express_route_authorizations, {})
    wvd_applications                       = try(var.compute.wvd_applications, {})
    wvd_application_groups                 = try(var.compute.wvd_application_groups, {})
    wvd_host_pools                         = try(var.compute.wvd_host_pools, {})
    virtual_desktop_scaling_plans          = try(var.compute.virtual_desktop_scaling_plans, {})
    dev_centers                            = try(var.compute.dev_centers, {})
    wvd_workspaces                         = try(var.compute.wvd_workspaces, {})
    virtual_machines                       = try(var.compute.virtual_machines, {})
    virtual_machine_scale_sets             = try(var.compute.virtual_machine_scale_sets, {})
    runbooks                               = try(var.compute.runbooks, {})
  }

  communication = {
    communication_services       = try(var.communication.communication_services, {})
    email_communication_services = try(var.communication.email_communication_services, {})
  }
  purview = {
    purview_accounts = try(var.purview.purview_accounts, {})
  }
  database = {
    app_config                   = try(var.database.app_config, {})
    azurerm_redis_caches         = try(var.database.azurerm_redis_caches, {})
    cosmos_dbs                   = try(var.database.cosmos_dbs, {})
    cosmosdb_sql_databases       = try(var.database.cosmosdb_sql_databases, {})
    cosmosdb_role_definitions    = try(var.database.cosmosdb_role_definitions, {})
    cosmosdb_role_mapping        = try(var.database.cosmosdb_role_mapping, {})
    database_migration_services  = try(var.database.database_migration_services, {})
    database_migration_projects  = try(var.database.database_migration_projects, {})
    databricks_workspaces        = try(var.database.databricks_workspaces, {})
    databricks_access_connectors = try(var.database.databricks_access_connectors, {})
    # fabric_capacities moved to analytics rail
    machine_learning_workspaces        = try(var.database.machine_learning_workspaces, {})
    mssql_databases                    = try(var.database.mssql_databases, {})
    mssql_elastic_pools                = try(var.database.mssql_elastic_pools, {})
    mssql_failover_groups              = try(var.database.mssql_failover_groups, {})
    mssql_managed_databases            = try(var.database.mssql_managed_databases, {})
    mssql_managed_databases_backup_ltr = try(var.database.mssql_managed_databases_backup_ltr, {})
    mssql_managed_databases_restore    = try(var.database.mssql_managed_databases_restore, {})
    mssql_managed_instances            = try(var.database.mssql_managed_instances, {})
    mssql_managed_instances_secondary  = try(var.database.mssql_managed_instances_secondary, {})
    mssql_mi_administrators            = try(var.database.mssql_mi_administrators, {})
    mssql_mi_failover_groups           = try(var.database.mssql_mi_failover_groups, {})
    mssql_mi_secondary_tdes            = try(var.database.mssql_mi_secondary_tdes, {})
    mssql_mi_tdes                      = try(var.database.mssql_mi_tdes, {})
    mssql_servers                      = try(var.database.mssql_servers, {})
    mysql_databases                    = try(var.database.mysql_databases, {})
    mysql_flexible_servers             = try(var.database.mysql_flexible_servers, {})
    postgresql_flexible_servers        = try(var.database.postgresql_flexible_servers, {})
    synapse_workspaces                 = try(var.database.synapse_workspaces, {})


    data_explorer = {
      kusto_clusters                         = try(var.database.data_explorer.kusto_clusters, {})
      kusto_databases                        = try(var.database.data_explorer.kusto_databases, {})
      kusto_attached_database_configurations = try(var.database.data_explorer.kusto_attached_database_configurations, {})
      kusto_cluster_customer_managed_keys    = try(var.database.data_explorer.kusto_cluster_customer_managed_keys, {})
      kusto_cluster_principal_assignments    = try(var.database.data_explorer.kusto_cluster_principal_assignments, {})
      kusto_database_principal_assignments   = try(var.database.data_explorer.kusto_database_principal_assignments, {})
      kusto_eventgrid_data_connections       = try(var.database.data_explorer.kusto_eventgrid_data_connections, {})
      kusto_eventhub_data_connections        = try(var.database.data_explorer.kusto_eventhub_data_connections, {})
      kusto_iothub_data_connections          = try(var.database.data_explorer.kusto_iothub_data_connections, {})
    }
  }

  data_factory = {
    data_factory                                 = try(var.data_factory.data_factory, {})
    data_factory_pipeline                        = try(var.data_factory.data_factory_pipeline, {})
    data_factory_trigger_schedule                = try(var.data_factory.data_factory_trigger_schedule, {})
    data_factory_integration_runtime_azure_ssis  = try(var.data_factory.data_factory_integration_runtime_azure_ssis, {})
    data_factory_integration_runtime_self_hosted = try(var.data_factory.data_factory_integration_runtime_self_hosted, {})
    datasets = {
      azure_blob       = try(var.data_factory.datasets.azure_blob, {})
      cosmosdb_sqlapi  = try(var.data_factory.datasets.cosmosdb_sqlapi, {})
      delimited_text   = try(var.data_factory.datasets.delimited_text, {})
      http             = try(var.data_factory.datasets.http, {})
      json             = try(var.data_factory.datasets.json, {})
      mysql            = try(var.data_factory.datasets.mysql, {})
      postgresql       = try(var.data_factory.datasets.postgresql, {})
      sql_server_table = try(var.data_factory.datasets.sql_server_table, {})
    }
    linked_services = {
      azure_blob_storage = try(var.data_factory.linked_services.azure_blob_storage, {})
      azure_databricks   = try(var.data_factory.linked_services.azure_databricks, {})
      cosmosdb           = try(var.data_factory.linked_services.cosmosdb, {})
      key_vault          = try(var.data_factory.linked_services.key_vault, {})
      mysql              = try(var.data_factory.linked_services.mysql, {})
      postgresql         = try(var.data_factory.linked_services.postgresql, {})
      sql_server         = try(var.data_factory.linked_services.sql_server, {})
      web                = try(var.data_factory.linked_services.web, {})
    }
  }

  data_protection = {
    backup_vaults                     = try(var.data_protection.backup_vaults, {})
    backup_vault_policies             = try(var.data_protection.backup_vault_policies, {})
    backup_vault_instances            = try(var.data_protection.backup_vault_instances, {})
    data_protection_resource_guards   = try(var.data_protection.data_protection_resource_guards, {})
    data_protection_backup_extensions = try(var.data_protection.data_protection_backup_extensions, {})
  }

  dynamic_app_settings_combined_objects = {
    app_config                   = local.combined_objects_app_config
    azure_container_registries   = local.combined_objects_azure_container_registries
    client_config                = tomap({ (local.client_config.landingzone_key) = { config = local.client_config } })
    cosmos_dbs                   = local.combined_objects_cosmos_dbs
    cosmosdb_sql_databases       = local.combined_objects_cosmosdb_sql_databases
    event_hub_namespaces         = local.combined_objects_event_hub_namespaces
    event_hubs                   = local.combined_objects_event_hubs
    keyvaults                    = local.combined_objects_keyvaults
    log_analytics                = local.combined_objects_log_analytics
    azurerm_application_insights = local.combined_objects_application_insights
    machine_learning_workspaces  = local.combined_objects_machine_learning
    managed_identities           = local.combined_objects_managed_identities
    mssql_databases              = local.combined_objects_mssql_databases
    mssql_servers                = local.combined_objects_mssql_servers
    maintenance_configuration    = local.combined_objects_maintenance_configuration
    signalr_services             = local.combined_objects_signalr_services
    storage_accounts             = local.combined_objects_storage_accounts
    networking                   = local.combined_objects_networking
  }

  dynamic_app_config_combined_objects = {
    azure_container_registries   = local.combined_objects_azure_container_registries
    azurerm_application_insights = tomap({ (local.client_config.landingzone_key) = module.azurerm_application_insights })
    client_config                = tomap({ (local.client_config.landingzone_key) = { config = local.client_config } })
    keyvaults                    = local.combined_objects_keyvaults
    logic_app_workflow           = local.combined_objects_logic_app_workflow
    machine_learning_workspaces  = local.combined_objects_machine_learning
    managed_identities           = local.combined_objects_managed_identities
    resource_groups              = local.combined_objects_resource_groups
    storage_accounts             = local.combined_objects_storage_accounts
  }

  global_settings = merge({
    default_region     = try(var.global_settings.default_region, "region1")
    environment        = try(var.global_settings.environment, var.environment)
    inherit_tags       = try(var.global_settings.inherit_tags, false)
    prefix             = try(var.global_settings.prefix, null)
    suffix             = try(var.global_settings.suffix, null)
    prefix_with_hyphen = try(var.global_settings.prefix_with_hyphen, format("%s-", try(var.global_settings.prefix, try(var.global_settings.prefixes[0], random_string.prefix[0].result))))
    prefixes           = try(var.global_settings.prefix, null) == "" ? null : try([var.global_settings.prefix], try(var.global_settings.prefixes, [random_string.prefix[0].result]))
    suffixes           = try(var.global_settings.suffixes, null) == "" ? null : try([var.global_settings.suffix], try(var.global_settings.suffixes, try([random_string.suffix[0].result], null)))
    random_length      = try(var.global_settings.random_length, 0)
    random_seed        = try(var.global_settings.random_seed, null)
    resource_types     = try(var.global_settings.resource_types, [])
    separator          = try(var.global_settings.separator, "-")
    passthrough        = try(var.global_settings.passthrough, false)
    regions            = try(var.global_settings.regions, null)
    tags               = try(var.global_settings.tags, null)
    use_slug           = try(var.global_settings.use_slug, true),
    clean_input        = try(var.global_settings.clean_input, true)
  }, var.global_settings)

  logic_app = {
    integration_service_environment = try(var.logic_app.integration_service_environment, {})
    logic_app_action_custom         = try(var.logic_app.logic_app_action_custom, {})
    logic_app_action_http           = try(var.logic_app.logic_app_action_http, {})
    logic_app_integration_account   = try(var.logic_app.logic_app_integration_account, {})
    logic_app_trigger_custom        = try(var.logic_app.logic_app_trigger_custom, {})
    logic_app_trigger_http_request  = try(var.logic_app.logic_app_trigger_http_request, {})
    logic_app_trigger_recurrence    = try(var.logic_app.logic_app_trigger_recurrence, {})
    logic_app_workflow              = try(var.logic_app.logic_app_workflow, {})
    logic_app_standard              = try(var.logic_app.logic_app_standard, {})
  }

  cognitive_services = {
    ai_services                            = try(var.cognitive_services.ai_services, {})
    ai_foundry                             = try(var.cognitive_services.ai_foundry, {})
    cognitive_account_project              = try(var.cognitive_services.cognitive_account_project, {})
    cognitive_services_account             = try(var.cognitive_services.cognitive_services_account, {})
    cognitive_account_customer_managed_key = try(var.cognitive_services.cognitive_account_customer_managed_key, {})
    cognitive_deployment                   = try(var.cognitive_services.cognitive_deployment, {})
  }
  bot = {
    azure_bots = try(var.bot.azure_bots, {})
  }
  chaos_studio = {
    chaos_studio_targets      = try(var.chaos_studio.chaos_studio_targets, {})
    chaos_studio_capabilities = try(var.chaos_studio.chaos_studio_capabilities, {})
    chaos_studio_experiments  = try(var.chaos_studio.chaos_studio_experiments, {})
  }
  search_services = {
    search_services = try(var.search_services.search_services, {})
  }
  maps = {
    maps_accounts = try(var.maps.maps_accounts, {})
  }
  messaging = {
    signalr_services                    = try(var.messaging.signalr_services, {})
    servicebus_namespaces               = try(var.messaging.servicebus_namespaces, {})
    servicebus_queues                   = try(var.messaging.servicebus_queues, {})
    servicebus_topics                   = try(var.messaging.servicebus_topics, {})
    eventgrid_domain                    = try(var.messaging.eventgrid_domain, {})
    eventgrid_namespaces                = try(var.messaging.eventgrid_namespaces, {})
    eventgrid_topic                     = try(var.messaging.eventgrid_topic, {})
    eventgrid_event_subscription        = try(var.messaging.eventgrid_event_subscription, {})
    eventgrid_domain_topic              = try(var.messaging.eventgrid_domain_topic, {})
    eventgrid_system_topic              = try(var.messaging.eventgrid_system_topic, {})
    eventgrid_system_event_subscription = try(var.messaging.eventgrid_system_event_subscription, {})
    web_pubsubs                         = try(var.messaging.web_pubsubs, {})
    web_pubsub_hubs                     = try(var.messaging.web_pubsub_hubs, {})
    notification_hub_namespaces         = try(var.messaging.notification_hub_namespaces, {})
  }

  networking = {
    application_gateway_applications                        = try(var.networking.application_gateway_applications, {})
    application_gateway_applications_v1                     = try(var.networking.application_gateway_applications_v1, {})
    application_gateway_platforms                           = try(var.networking.application_gateway_platforms, {})
    application_gateway_waf_policies                        = try(var.networking.application_gateway_waf_policies, {})
    application_gateways                                    = try(var.networking.application_gateways, {})
    application_security_groups                             = try(var.networking.application_security_groups, {})
    azurerm_firewall_application_rule_collection_definition = try(var.networking.azurerm_firewall_application_rule_collection_definition, {})
    azurerm_firewall_nat_rule_collection_definition         = try(var.networking.azurerm_firewall_nat_rule_collection_definition, {})
    azurerm_firewall_network_rule_collection_definition     = try(var.networking.azurerm_firewall_network_rule_collection_definition, {})
    azurerm_firewall_policies                               = try(var.networking.azurerm_firewall_policies, {})
    azurerm_firewall_policy_rule_collection_groups          = try(var.networking.azurerm_firewall_policy_rule_collection_groups, {})
    azurerm_firewalls                                       = try(var.networking.azurerm_firewalls, {})
    azurerm_routes                                          = try(var.networking.azurerm_routes, {})
    ddos_services                                           = try(var.networking.ddos_services, {})
    dns_zone_records                                        = try(var.networking.dns_zone_records, {})
    dns_zones                                               = try(var.networking.dns_zones, {})
    domain_name_registrations                               = try(var.networking.domain_name_registrations, {})
    express_route_circuit_authorizations                    = try(var.networking.express_route_circuit_authorizations, {})
    express_route_circuit_peerings                          = try(var.networking.express_route_circuit_peerings, {})
    express_route_circuits                                  = try(var.networking.express_route_circuits, {})
    express_route_connections                               = try(var.networking.express_route_connections, {})
    frontdoor_custom_https_configuration                    = try(var.networking.frontdoor_custom_https_configuration, {})
    frontdoor_rules_engine                                  = try(var.networking.frontdoor_rules_engine, {})
    ip_groups                                               = try(var.networking.ip_groups, {})
    lb                                                      = try(var.networking.lb, {})
    lb_backend_address_pool                                 = try(var.networking.lb_backend_address_pool, {})
    lb_backend_address_pool_address                         = try(var.networking.lb_backend_address_pool_address, {})
    lb_nat_pool                                             = try(var.networking.lb_nat_pool, {})
    lb_nat_rule                                             = try(var.networking.lb_nat_rule, {})
    lb_outbound_rule                                        = try(var.networking.lb_outbound_rule, {})
    lb_probe                                                = try(var.networking.lb_probe, {})
    lb_rule                                                 = try(var.networking.lb_rule, {})
    load_balancers                                          = try(var.networking.load_balancers, {})
    local_network_gateways                                  = try(var.networking.local_network_gateways, {})
    nat_gateways                                            = try(var.networking.nat_gateways, {})
    network_interface_backend_address_pool_association      = try(var.networking.network_interface_backend_address_pool_association, {})
    network_managers                                        = try(var.networking.network_managers, {})
    network_manager_ipam_pools                              = try(var.networking.network_manager_ipam_pools, {})
    application_load_balancers                              = try(var.networking.application_load_balancers, {})
    network_manager_admin_rules                             = try(var.networking.network_manager_admin_rules, {})
    network_manager_admin_rule_collections                  = try(var.networking.network_manager_admin_rule_collections, {})
    network_manager_connectivity_configurations             = try(var.networking.network_manager_connectivity_configurations, {})
    network_manager_deployments                             = try(var.networking.network_manager_deployments, {})
    network_manager_management_group_connections            = try(var.networking.network_manager_management_group_connections, {})
    network_manager_network_groups                          = try(var.networking.network_manager_network_groups, {})
    network_manager_security_admin_configurations           = try(var.networking.network_manager_security_admin_configurations, {})
    network_manager_scope_connections                       = try(var.networking.network_manager_scope_connection, {})
    network_manager_static_members                          = try(var.networking.network_manager_static_members, {})
    network_manager_subscription_connections                = try(var.networking.network_manager_subscription_connections, {})
    network_interface_ip_configurations                     = try(var.networking.network_interface_ip_configurations, {})
    network_profiles                                        = try(var.networking.network_profiles, {})
    network_security_group_definition                       = try(var.networking.network_security_group_definition, {})
    network_security_security_rules                         = try(var.networking.network_security_security_rules, {})
    network_security_perimeters                             = try(var.networking.network_security_perimeters, {})
    network_watchers                                        = try(var.networking.network_watchers, {})
    private_dns                                             = try(var.networking.private_dns, {})
    private_dns_resolvers                                   = try(var.networking.private_dns_resolvers, {})
    private_dns_resolver_inbound_endpoints                  = try(var.networking.private_dns_resolver_inbound_endpoints, {})
    private_dns_resolver_outbound_endpoints                 = try(var.networking.private_dns_resolver_outbound_endpoints, {})
    private_dns_resolver_dns_forwarding_rulesets            = try(var.networking.private_dns_resolver_dns_forwarding_rulesets, {})
    private_dns_resolver_forwarding_rules                   = try(var.networking.private_dns_resolver_forwarding_rules, {})
    private_dns_resolver_virtual_network_links              = try(var.networking.private_dns_resolver_virtual_network_links, {})
    private_dns_vnet_links                                  = try(var.networking.private_dns_vnet_links, {})
    public_ip_addresses                                     = try(var.networking.public_ip_addresses, {})
    relay_hybrid_connection                                 = try(var.networking.relay_hybrid_connection, {})
    relay_namespace                                         = try(var.networking.relay_namespace, {})
    public_ip_prefixes                                      = try(var.networking.public_ip_prefixes, {})
    route_servers                                           = try(var.networking.route_servers, {})
    route_tables                                            = try(var.networking.route_tables, {})
    subnet_service_endpoint_storage_policies                = try(var.networking.subnet_service_endpoint_storage_policies, {})
    traffic_manager_profile                                 = try(var.networking.traffic_manager_profile, {})
    traffic_manager_nested_endpoint                         = try(var.networking.traffic_manager_nested_endpoint, {})
    traffic_manager_external_endpoint                       = try(var.networking.traffic_manager_external_endpoint, {})
    traffic_manager_azure_endpoint                          = try(var.networking.traffic_manager_azure_endpoint, {})
    vhub_peerings                                           = try(var.networking.vhub_peerings, {})
    virtual_hub_connections                                 = try(var.networking.virtual_hub_connections, {})
    virtual_hub_er_gateway_connections                      = try(var.networking.virtual_hub_er_gateway_connections, {})
    virtual_hub_route_table_routes                          = try(var.networking.virtual_hub_route_table_routes, {})
    virtual_hub_route_tables                                = try(var.networking.virtual_hub_route_tables, {})
    virtual_hubs                                            = try(var.networking.virtual_hubs, {})
    virtual_network_gateway_connections                     = try(var.networking.virtual_network_gateway_connections, {})
    virtual_network_gateways                                = try(var.networking.virtual_network_gateways, {})
    virtual_subnets                                         = try(var.networking.virtual_subnets, {})
    virtual_wans                                            = try(var.networking.virtual_wans, {})
    vnet_peerings                                           = try(var.networking.vnet_peerings, {})
    vnet_peerings_v1                                        = try(var.networking.vnet_peerings_v1, {})
    vnets                                                   = try(var.networking.vnets, {})
    vpn_gateway_connections                                 = try(var.networking.vpn_gateway_connections, {})
    vpn_gateway_nat_rules                                   = try(var.networking.vpn_gateway_nat_rules, {})
    vpn_sites                                               = try(var.networking.vpn_sites, {})
  }

  palo_alto = {
    cloudngfws = try(var.palo_alto.cloudngfws, {})
  }

  object_id = coalesce(var.logged_user_objectId, var.logged_aad_app_objectId, try(data.azuread_client_config.current.object_id, null), try(data.azuread_service_principal.logged_in_app[0].object_id, null))

  security = {
    disk_encryption_sets                  = try(var.security.disk_encryption_sets, {})
    keyvault_managed_hsms                 = try(var.security.keyvault_managed_hsms, {})
    dynamic_keyvault_secrets              = try(var.security.dynamic_keyvault_secrets, {})
    keyvault_certificate_issuers          = try(var.security.keyvault_certificate_issuers, {})
    keyvault_certificate_requests         = try(var.security.keyvault_certificate_requests, {})
    keyvault_certificates                 = try(var.security.keyvault_certificates, {})
    keyvault_keys                         = try(var.security.keyvault_keys, {})
    lighthouse_definitions                = try(var.security.lighthouse_definitions, {})
    security_center_subscription_pricings = try(var.security.security_center_subscription_pricings, {})
    sentinel_automation_rules             = try(var.security.sentinel_automation_rules, {})
    sentinel_watchlists                   = try(var.security.sentinel_watchlists, {})
    sentinel_watchlist_items              = try(var.security.sentinel_watchlist_items, {})
    sentinel_ar_fusions                   = try(var.security.sentinel_ar_fusions, {})
    sentinel_ar_ml_behavior_analytics     = try(var.security.sentinel_ar_ml_behavior_analytics, {})
    sentinel_ar_ms_security_incidents     = try(var.security.sentinel_ar_ms_security_incidents, {})
    sentinel_ar_scheduled                 = try(var.security.sentinel_ar_scheduled, {})
    sentinel_dc_aad                       = try(var.security.sentinel_dc_aad, {})
    sentinel_dc_app_security              = try(var.security.sentinel_dc_app_security, {})
    sentinel_dc_aws                       = try(var.security.sentinel_dc_aws, {})
    sentinel_dc_azure_threat_protection   = try(var.security.sentinel_dc_azure_threat_protection, {})
    sentinel_dc_ms_threat_protection      = try(var.security.sentinel_dc_ms_threat_protection, {})
    sentinel_dc_office_365                = try(var.security.sentinel_dc_office_365, {})
    sentinel_dc_security_center           = try(var.security.sentinel_dc_security_center, {})
    sentinel_dc_threat_intelligence       = try(var.security.sentinel_dc_threat_intelligence, {})
  }

  shared_services = {
    automations                               = try(var.shared_services.automations, {})
    automation_powershell72_module            = try(var.shared_services.automation_powershell72_module, {})
    automation_schedules                      = try(var.shared_services.automation_schedules, {})
    automation_runbooks                       = try(var.shared_services.automation_runbooks, {})
    automation_log_analytics_links            = try(var.shared_services.automation_log_analytics_links, {})
    automation_software_update_configurations = try(var.shared_services.automation_software_update_configurations, {})
    consumption_budgets                       = try(var.shared_services.consumption_budgets, {})
    cost_anomaly_alerts                       = try(var.shared_services.cost_anomaly_alerts, {})
    image_definitions                         = try(var.shared_services.image_definitions, {})
    log_analytics_storage_insights            = try(var.shared_services.log_analytics_storage_insights, {})
    log_analytics_extensions                  = try(var.shared_services.log_analytics_extensions, {})
    monitor_autoscale_settings                = try(var.shared_services.monitor_autoscale_settings, {})
    monitor_action_groups                     = try(var.shared_services.monitor_action_groups, {})
    monitoring                                = try(var.shared_services.monitoring, {})
    monitor_metric_alert                      = try(var.shared_services.monitor_metric_alert, {})
    monitor_activity_log_alert                = try(var.shared_services.monitor_activity_log_alert, {})
    monitor_private_link_scopes               = try(var.shared_services.monitor_private_link_scopes, {})
    monitor_data_collection_endpoints         = try(var.shared_services.monitor_data_collection_endpoints, {})
    monitor_data_collection_rules             = try(var.shared_services.monitor_data_collection_rules, {})
    monitor_data_collection_rule_associations = try(var.shared_services.monitor_data_collection_rule_associations, {})
    monitor_workspaces                        = try(var.shared_services.monitor_workspaces, {})
    packer_service_principal                  = try(var.shared_services.packer_service_principal, {})
    packer_build                              = try(var.shared_services.packer_build, {})
    recovery_vaults                           = try(var.shared_services.recovery_vaults, {})
    management_locks                          = try(var.shared_services.management_locks, {})
    shared_image_galleries                    = try(var.shared_services.shared_image_galleries, {})
  }

  storage = {
    netapp_accounts                 = try(var.storage.netapp_accounts, {})
    storage_account_blobs           = try(var.storage.storage_account_blobs, {})
    storage_account_file_shares     = try(var.storage.storage_account_file_shares, {})
    storage_account_queues          = try(var.storage.storage_account_queues, {})
    storage_account_static_websites = try(var.storage.storage_account_static_websites, {})
    storage_containers              = try(var.storage.storage_containers, {})
  }

  webapp = {
    app_service_environments                          = try(var.webapp.app_service_environments, {})
    app_service_environments_v3                       = try(var.webapp.app_service_environments_v3, {})
    azurerm_application_insights                      = try(var.webapp.azurerm_application_insights, {})
    azurerm_application_insights_analytics_item       = try(var.webapp.azurerm_application_insights_analytics_item, {})
    azurerm_application_insights_api_key              = try(var.webapp.azurerm_application_insights_api_key, {})
    azurerm_application_insights_smart_detection_rule = try(var.webapp.azurerm_application_insights_smart_detection_rule, {})
    azurerm_application_insights_workbook             = try(var.webapp.azurerm_application_insights_workbook, {})
    azurerm_application_insights_workbook_template    = try(var.webapp.azurerm_application_insights_workbook_template, {})
    azurerm_application_insights_web_test             = try(var.webapp.azurerm_application_insights_web_test, {})
    azurerm_application_insights_standard_web_test    = try(var.webapp.azurerm_application_insights_standard_web_test, {})

    linux_function_apps            = try(var.webapp.linux_function_apps, {})
    function_app_flex_consumptions = try(var.webapp.function_app_flex_consumptions, {})
    linux_web_apps                 = try(var.webapp.linux_web_apps, {})
    windows_function_apps          = try(var.webapp.windows_function_apps, {})
    windows_web_apps               = try(var.webapp.windows_web_apps, {})
    static_sites                   = try(var.webapp.static_sites, {})
    service_plans                  = try(var.webapp.service_plans, {})
  }

  enable = {
    bastion_hosts    = try(var.enable.bastion_hosts, true)
    virtual_machines = try(var.enable.virtual_machines, true)
  }

  identity = {
    active_directory_domain_service             = try(var.identity.active_directory_domain_service, {})
    active_directory_domain_service_replica_set = try(var.identity.active_directory_domain_service_replica_set, {})
    active_directory_domain_service_trust       = try(var.identity.active_directory_domain_service_trust, {})

  }

  apim = {
    api_management                                 = try(var.apim.api_management, {})
    api_management_ai_backend                      = try(var.apim.api_management_ai_backend, {})
    api_management_backend_pool                    = try(var.apim.api_management_backend_pool, {})
    api_management_api                             = try(var.apim.api_management_api, {})
    api_management_logger                          = try(var.apim.api_management_logger, {})
    api_management_api_diagnostic                  = try(var.apim.api_management_api_diagnostic, {})
    api_management_api_operation                   = try(var.apim.api_management_api_operation, {})
    api_management_backend                         = try(var.apim.api_management_backend, {})
    api_management_api_policy                      = try(var.apim.api_management_api_policy, {})
    api_management_api_operation_tag               = try(var.apim.api_management_api_operation_tag, {})
    api_management_api_operation_policy            = try(var.apim.api_management_api_operation_policy, {})
    api_management_certificate                     = try(var.apim.api_management_certificate, {})
    api_management_custom_domain                   = try(var.apim.api_management_custom_domain, {})
    api_management_diagnostic                      = try(var.apim.api_management_diagnostic, {})
    api_management_user                            = try(var.apim.api_management_user, {})
    api_management_gateway                         = try(var.apim.api_management_gateway, {})
    api_management_gateway_api                     = try(var.apim.api_management_gateway_api, {})
    api_management_group                           = try(var.apim.api_management_group, {})
    api_management_subscription                    = try(var.apim.api_management_subscription, {})
    api_management_product                         = try(var.apim.api_management_product, {})
    api_management_named_value                     = try(var.apim.api_management_named_value, {})
    api_management_api_release                     = try(var.apim.api_management_api_release, {})
    api_management_api_schema                      = try(var.apim.api_management_api_schema, {})
    api_management_api_tag                         = try(var.apim.api_management_api_tag, {})
    api_management_api_tag_description             = try(var.apim.api_management_api_tag_description, {})
    api_management_api_version_set                 = try(var.apim.api_management_api_version_set, {})
    api_management_gateway_certificate_authority   = try(var.apim.api_management_gateway_certificate_authority, {})
    api_management_gateway_host_name_configuration = try(var.apim.api_management_gateway_host_name_configuration, {})
    api_management_global_schema                   = try(var.apim.api_management_global_schema, {})
    api_management_group_user                      = try(var.apim.api_management_group_user, {})
    api_management_policy                          = try(var.apim.api_management_policy, {})
    api_management_policy_fragment                 = try(var.apim.api_management_policy_fragment, {})
    api_management_product_api                     = try(var.apim.api_management_product_api, {})
    api_management_product_group                   = try(var.apim.api_management_product_group, {})
    api_management_product_tag                     = try(var.apim.api_management_product_tag, {})
    api_management_redis_cache                     = try(var.apim.api_management_redis_cache, {})
    api_management_standalone_gateway              = try(var.apim.api_management_standalone_gateway, {})
    api_management_tag                             = try(var.apim.api_management_tag, {})
    api_management_authorization_server            = try(var.apim.api_management_authorization_server, {})
    api_management_email_template                  = try(var.apim.api_management_email_template, {})
    api_management_identity_provider_aad           = try(var.apim.api_management_identity_provider_aad, {})
    api_management_identity_provider_aadb2c        = try(var.apim.api_management_identity_provider_aadb2c, {})
    api_management_identity_provider_facebook      = try(var.apim.api_management_identity_provider_facebook, {})
    api_management_identity_provider_google        = try(var.apim.api_management_identity_provider_google, {})
    api_management_identity_provider_microsoft     = try(var.apim.api_management_identity_provider_microsoft, {})
    api_management_identity_provider_twitter       = try(var.apim.api_management_identity_provider_twitter, {})
    api_management_notification_recipient_email    = try(var.apim.api_management_notification_recipient_email, {})
    api_management_notification_recipient_user     = try(var.apim.api_management_notification_recipient_user, {})
    api_management_openid_connect_provider         = try(var.apim.api_management_openid_connect_provider, {})
    api_management_workspace                       = try(var.apim.api_management_workspace, {})
    api_management_workspace_api_version_set       = try(var.apim.api_management_workspace_api_version_set, {})
    api_management_workspace_certificate           = try(var.apim.api_management_workspace_certificate, {})
    api_management_workspace_named_value           = try(var.apim.api_management_workspace_named_value, {})
    api_management_workspace_policy                = try(var.apim.api_management_workspace_policy, {})
    api_management_workspace_policy_fragment       = try(var.apim.api_management_workspace_policy_fragment, {})
    api_management_product_policy                  = try(var.apim.api_management_product_policy, {})
  }
  integration = {
    api_center = try(var.integration.api_center, {})
  }
  iot = {
    digital_twins_instances             = try(var.iot.digital_twins_instances, {})
    digital_twins_endpoint_eventhubs    = try(var.iot.digital_twins_endpoint_eventhubs, {})
    digital_twins_endpoint_eventgrids   = try(var.iot.digital_twins_endpoint_eventgrids, {})
    digital_twins_endpoint_servicebuses = try(var.iot.digital_twins_endpoint_servicebuses, {})
    iot_hub                             = try(var.iot.iot_hub, {})
    iot_hub_consumer_groups             = try(var.iot.iot_hub_consumer_groups, {})
    iot_hub_certificate                 = try(var.iot.iot_hub_certificate, {})
    iot_hub_shared_access_policy        = try(var.iot.iot_hub_shared_access_policy, {})
    iot_hub_dps                         = try(var.iot.iot_hub_dps, {})
    iot_dps_certificate                 = try(var.iot.iot_dps_certificate, {})
    iot_dps_shared_access_policy        = try(var.iot.iot_dps_shared_access_policy, {})
    iot_security_solution               = try(var.iot.iot_security_solution, {})
    iot_security_device_group           = try(var.iot.iot_security_device_group, {})
    iot_central_application             = try(var.iot.iot_central_application, {})
  }

  powerbi_embedded = try(var.powerbi_embedded, {})

  maintenance = {
    maintenance_configuration              = try(var.maintenance.maintenance_configuration, {})
    maintenance_assignment_virtual_machine = try(var.maintenance.maintenance_assignment_virtual_machine, {})
    maintenance_assignment_dynamic_scope   = try(var.maintenance.maintenance_assignment_dynamic_scope, {})
  }

  dashboards = {
    grafana = try(var.dashboards.grafana, {})
  }

  load_test = try(var.load_test, {})

  pim = {
    pim_active_role_assignments   = try(var.pim.pim_active_role_assignments, {})
    pim_eligible_role_assignments = try(var.pim.pim_eligible_role_assignments, {})
    pim_group_assignments         = try(var.pim.pim_group_assignments, {})
    pim_role_management_policies  = try(var.pim.pim_role_management_policies, {})
  }
}
