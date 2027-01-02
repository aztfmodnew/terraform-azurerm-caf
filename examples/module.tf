module "example" {
  source = "../"


  current_landingzone_key               = var.landingzone.key
  custom_role_definitions               = var.custom_role_definitions
  data_sources                          = var.data_sources
  event_hub_auth_rules                  = var.event_hub_auth_rules
  event_hub_consumer_groups             = var.event_hub_consumer_groups
  event_hub_namespace_auth_rules        = var.event_hub_namespace_auth_rules
  event_hub_namespaces                  = var.event_hub_namespaces
  event_hubs                            = var.event_hubs
  global_settings                       = var.global_settings
  keyvault_access_policies              = var.keyvault_access_policies
  keyvault_certificate_issuers          = var.keyvault_certificate_issuers
  keyvaults                             = var.keyvaults
  log_analytics                         = var.log_analytics
  logged_aad_app_objectId               = var.logged_aad_app_objectId
  logged_user_objectId                  = var.logged_user_objectId
  managed_identities                    = var.managed_identities
  resource_groups                       = var.resource_groups
  role_mapping                          = var.role_mapping
  storage_accounts                      = var.storage_accounts
  subscriptions                         = var.subscriptions
  invoice_sections                      = var.invoice_sections
  subscription_billing_role_assignments = var.subscription_billing_role_assignments
  resource_provider_registration        = var.resource_provider_registration
  var_folder_path                       = var.var_folder_path
  tags                                  = local.tags
  environment                           = var.environment
  cache                                 = var.cache

  aadb2c = {
    aadb2c_directory = var.aadb2c_directory
  }

  analytics = {
    fabric_capacities = var.fabric_capacities
  }

  azuread = {
    azuread_administrative_unit_members = var.azuread_administrative_unit_members
    azuread_administrative_units        = var.azuread_administrative_units
    azuread_api_permissions             = var.azuread_api_permissions
    azuread_applications                = var.azuread_applications
    azuread_apps                        = var.azuread_apps
    azuread_credential_policies         = var.azuread_credential_policies
    azuread_credentials                 = var.azuread_credentials
    azuread_groups                      = var.azuread_groups
    azuread_groups_membership           = var.azuread_groups_membership
    azuread_roles                       = var.azuread_roles
    azuread_service_principal_passwords = var.azuread_service_principal_passwords
    azuread_service_principals          = var.azuread_service_principals
    azuread_service_principal_names     = var.azuread_service_principal_names
    azuread_users                       = var.azuread_users
  }
  # # Defaulted, you can declare an override if you dont target Azure public
  # cloud = {
  #   acrLoginServerEndpoint                      = var.acrLoginServerEndpoint
  #   attestationEndpoint                         = var.attestationEndpoint
  #   azureDatalakeAnalyticsCatalogAndJobEndpoint = var.azureDatalakeAnalyticsCatalogAndJobEndpoint
  #   azureDatalakeStoreFileSystemEndpoint        = var.azureDatalakeStoreFileSystemEndpoint
  #   keyvaultDns                                 = var.keyvaultDns
  #   mhsmDns                                     = var.mhsmDns
  #   mysqlServerEndpoint                         = var.mysqlServerEndpoint
  #   postgresqlServerEndpoint                    = var.postgresqlServerEndpoint
  #   sqlServerHostname                           = var.sqlServerHostname
  #   storageEndpoint                             = var.storageEndpoint
  #   storageSyncEndpoint                         = var.storageSyncEndpoint
  #   synapseAnalyticsEndpoint                    = var.synapseAnalyticsEndpoint
  #   activeDirectory                             = var.activeDirectory
  #   activeDirectoryDataLakeResourceId           = var.activeDirectoryDataLakeResourceId
  #   activeDirectoryGraphResourceId              = var.activeDirectoryGraphResourceId
  #   activeDirectoryResourceId                   = var.activeDirectoryResourceId
  #   appInsightsResourceId                       = var.appInsightsResourceId
  #   appInsightsTelemetryChannelResourceId       = var.appInsightsTelemetryChannelResourceId
  #   attestationResourceId                       = var.attestationResourceId
  #   azmirrorStorageAccountResourceId            = var.azmirrorStorageAccountResourceId
  #   batchResourceId                             = var.batchResourceId
  #   gallery                                     = var.gallery
  #   logAnalyticsResourceId                      = var.logAnalyticsResourceId
  #   management                                  = var.management
  #   mediaResourceId                             = var.mediaResourceId
  #   microsoftGraphResourceId                    = var.microsoftGraphResourceId
  #   ossrdbmsResourceId                          = var.ossrdbmsResourceId
  #   portal                                      = var.portal
  #   resourceManager                             = var.resourceManager
  #   sqlManagement                               = var.sqlManagement
  #   synapseAnalyticsResourceId                  = var.synapseAnalyticsResourceId
  #   vmImageAliasDoc                             = var.vmImageAliasDoc
  # }

  cdn = {
    cdn_frontdoor_profiles = var.cdn_frontdoor_profiles
  }

  cognitive_services = {
    ai_services                            = var.ai_services
    ai_foundry                             = var.ai_foundry
    cognitive_account_project              = var.cognitive_account_project
    cognitive_services_account             = var.cognitive_services_account
    cognitive_account_customer_managed_key = var.cognitive_account_customer_managed_key
    cognitive_deployment                   = var.cognitive_deployment
  }
  bot = {
    azure_bots = var.azure_bots
  }
  chaos_studio = {
    chaos_studio = var.chaos_studio
  }
  communication = {
    communication_services       = var.communication_services
    email_communication_services = var.email_communication_services
  }
  compute = {
    aks_clusters                           = var.aks_clusters
    kubernetes_fleet_managers              = var.kubernetes_fleet_managers
    aro_clusters                           = var.aro_clusters
    availability_sets                      = var.availability_sets
    azure_container_registries             = var.azure_container_registries
    container_registry_cache_rules         = var.container_registry_cache_rules
    batch_accounts                         = var.batch_accounts
    batch_applications                     = var.batch_applications
    batch_jobs                             = var.batch_jobs
    batch_pools                            = var.batch_pools
    bastion_hosts                          = var.bastion_hosts
    container_apps                         = var.container_apps
    container_app_jobs                     = var.container_app_jobs
    container_app_dapr_components          = var.container_app_dapr_components
    container_app_environments             = var.container_app_environments
    container_app_environment_certificates = var.container_app_environment_certificates
    container_app_environment_storages     = var.container_app_environment_storages
    container_groups                       = var.container_groups
    dedicated_host_groups                  = var.dedicated_host_groups
    dedicated_hosts                        = var.dedicated_hosts
    machine_learning_compute_instance      = var.machine_learning_compute_instance
    proximity_placement_groups             = var.proximity_placement_groups
    runbooks                               = var.runbooks
    virtual_machine_scale_sets             = var.virtual_machine_scale_sets
    virtual_machines                       = var.virtual_machines
    vmware_private_clouds                  = var.vmware_private_clouds
    vmware_clusters                        = var.vmware_clusters
    vmware_express_route_authorizations    = var.vmware_express_route_authorizations
    wvd_applications                       = var.wvd_applications
    wvd_application_groups                 = var.wvd_application_groups
    wvd_host_pools                         = var.wvd_host_pools
    virtual_desktop_scaling_plans          = var.virtual_desktop_scaling_plans
    dev_centers                            = var.dev_centers
    wvd_workspaces                         = var.wvd_workspaces
  }
  diagnostics = {
    diagnostic_event_hub_namespaces = var.diagnostic_event_hub_namespaces
    diagnostic_log_analytics        = var.diagnostic_log_analytics
    diagnostic_storage_accounts     = var.diagnostic_storage_accounts
    diagnostics_definition          = var.diagnostics_definition
    diagnostics_destinations        = var.diagnostics_destinations
  }
  database = {
    app_config                         = var.app_config
    azurerm_redis_caches               = var.azurerm_redis_caches
    cosmos_dbs                         = var.cosmos_dbs
    cosmosdb_sql_databases             = var.cosmosdb_sql_databases
    cosmosdb_role_mapping              = var.cosmosdb_role_mapping
    cosmosdb_role_definitions          = var.cosmosdb_role_definitions
    databricks_workspaces              = var.databricks_workspaces
    database_migration_projects        = var.database_migration_projects
    database_migration_services        = var.database_migration_services
    databricks_access_connectors       = var.databricks_access_connectors
    machine_learning_workspaces        = var.machine_learning_workspaces
    mssql_databases                    = var.mssql_databases
    mssql_elastic_pools                = var.mssql_elastic_pools
    mssql_failover_groups              = var.mssql_failover_groups
    mssql_managed_databases            = var.mssql_managed_databases
    mssql_managed_databases_backup_ltr = var.mssql_managed_databases_backup_ltr
    mssql_managed_databases_restore    = var.mssql_managed_databases_restore
    mssql_managed_instances            = var.mssql_managed_instances
    mssql_managed_instances_secondary  = var.mssql_managed_instances_secondary
    mssql_mi_administrators            = var.mssql_mi_administrators
    mssql_mi_failover_groups           = var.mssql_mi_failover_groups
    mssql_mi_secondary_tdes            = var.mssql_mi_secondary_tdes
    mssql_mi_tdes                      = var.mssql_mi_tdes
    mssql_servers                      = var.mssql_servers
    mysql_flexible_servers             = var.mysql_flexible_server
    postgresql_flexible_servers        = var.postgresql_flexible_servers
    synapse_workspaces                 = var.synapse_workspaces
    data_explorer = {
      kusto_clusters                         = var.kusto_clusters
      kusto_databases                        = var.kusto_databases
      kusto_attached_database_configurations = var.kusto_attached_database_configurations
      kusto_cluster_customer_managed_keys    = var.kusto_cluster_customer_managed_keys
      kusto_cluster_principal_assignments    = var.kusto_cluster_principal_assignments
      kusto_database_principal_assignments   = var.kusto_database_principal_assignments
      kusto_eventgrid_data_connections       = var.kusto_eventgrid_data_connections
      kusto_eventhub_data_connections        = var.kusto_eventhub_data_connections
      kusto_iothub_data_connections          = var.kusto_iothub_data_connections
    }
  }
  data_protection = {
    backup_vaults                     = var.backup_vaults
    backup_vault_policies             = var.backup_vault_policies
    backup_vault_instances            = var.backup_vault_instances
    data_protection_resource_guards   = var.data_protection_resource_guards
    data_protection_backup_extensions = var.data_protection_backup_extensions
  }
  messaging = {
    signalr_services                    = var.signalr_services
    servicebus_namespaces               = var.servicebus_namespaces
    servicebus_topics                   = var.servicebus_topics
    servicebus_queues                   = var.servicebus_queues
    eventgrid_domain                    = var.eventgrid_domain
    eventgrid_namespaces                = var.eventgrid_namespaces
    eventgrid_topic                     = var.eventgrid_topic
    eventgrid_event_subscription        = var.eventgrid_event_subscription
    eventgrid_domain_topic              = var.eventgrid_domain_topic
    eventgrid_system_topic              = var.eventgrid_system_topic
    eventgrid_system_event_subscription = var.eventgrid_system_event_subscription
    web_pubsubs                         = var.web_pubsubs
    web_pubsub_hubs                     = var.web_pubsub_hubs
  }
  networking = {
    application_gateway_applications                        = var.application_gateway_applications
    application_gateway_applications_v1                     = var.application_gateway_applications_v1
    application_gateway_platforms                           = var.application_gateway_platforms
    application_gateway_waf_policies                        = var.application_gateway_waf_policies
    application_gateways                                    = var.application_gateways
    application_security_groups                             = var.application_security_groups
    azurerm_firewall_application_rule_collection_definition = var.azurerm_firewall_application_rule_collection_definition
    azurerm_firewall_nat_rule_collection_definition         = var.azurerm_firewall_nat_rule_collection_definition
    azurerm_firewall_network_rule_collection_definition     = var.azurerm_firewall_network_rule_collection_definition
    azurerm_firewall_policies                               = var.azurerm_firewall_policies
    azurerm_firewall_policy_rule_collection_groups          = var.azurerm_firewall_policy_rule_collection_groups
    azurerm_firewalls                                       = var.azurerm_firewalls
    azurerm_routes                                          = var.azurerm_routes
    ddos_services                                           = var.ddos_services
    dns_zone_records                                        = var.dns_zone_records
    dns_zones                                               = var.dns_zones
    domain_name_registrations                               = var.domain_name_registrations
    express_route_circuit_authorizations                    = var.express_route_circuit_authorizations
    express_route_circuits                                  = var.express_route_circuits
    ip_groups                                               = var.ip_groups
    lb                                                      = var.lb
    lb_backend_address_pool                                 = var.lb_backend_address_pool
    lb_backend_address_pool_address                         = var.lb_backend_address_pool_address
    lb_nat_pool                                             = var.lb_nat_pool
    lb_nat_rule                                             = var.lb_nat_rule
    lb_outbound_rule                                        = var.lb_outbound_rule
    lb_probe                                                = var.lb_probe
    lb_rule                                                 = var.lb_rule
    load_balancers                                          = var.load_balancers
    local_network_gateways                                  = var.local_network_gateways
    nat_gateways                                            = var.nat_gateways
    network_managers                                        = var.network_managers
    network_manager_ipam_pools                              = var.network_manager_ipam_pools
    application_load_balancers                              = var.application_load_balancers
    network_manager_admin_rules                             = var.network_manager_admin_rules
    network_manager_admin_rule_collections                  = var.network_manager_admin_rule_collections
    network_manager_connectivity_configurations             = var.network_manager_connectivity_configurations
    network_manager_deployments                             = var.network_manager_deployments
    network_manager_network_groups                          = var.network_manager_network_groups
    network_manager_security_admin_configurations           = var.network_manager_security_admin_configurations
    network_manager_management_group_connections            = var.network_manager_management_group_connections
    network_manager_scope_connections                       = var.network_manager_scope_connections
    network_manager_static_members                          = var.network_manager_static_members
    network_manager_subscription_connections                = var.network_manager_subscription_connections
    network_interface_backend_address_pool_association      = var.network_interface_backend_address_pool_association
    network_security_group_definition                       = var.network_security_group_definition
    network_security_perimeters                             = var.network_security_perimeters
    network_security_security_rules                         = var.network_security_security_rules
    network_watchers                                        = var.network_watchers
    private_dns                                             = var.private_dns
    private_dns_resolvers                                   = var.private_dns_resolvers
    private_dns_resolver_inbound_endpoints                  = var.private_dns_resolver_inbound_endpoints
    private_dns_resolver_outbound_endpoints                 = var.private_dns_resolver_outbound_endpoints
    private_dns_resolver_dns_forwarding_rulesets            = var.private_dns_resolver_dns_forwarding_rulesets
    private_dns_resolver_forwarding_rules                   = var.private_dns_resolver_forwarding_rules
    private_dns_resolver_virtual_network_links              = var.private_dns_resolver_virtual_network_links
    private_dns_vnet_links                                  = var.private_dns_vnet_links
    private_endpoints                                       = var.private_endpoints
    public_ip_addresses                                     = var.public_ip_addresses
    relay_namespace                                         = var.relay_namespace
    relay_hybrid_connection                                 = var.relay_hybrid_connection
    public_ip_prefixes                                      = var.public_ip_prefixes
    route_tables                                            = var.route_tables
    route_servers                                           = var.route_servers
    subnet_service_endpoint_storage_policies                = var.subnet_service_endpoint_storage_policies
    traffic_manager_profile                                 = var.traffic_manager_profile
    traffic_manager_nested_endpoint                         = var.traffic_manager_nested_endpoint
    traffic_manager_external_endpoint                       = var.traffic_manager_external_endpoint
    traffic_manager_azure_endpoint                          = var.traffic_manager_azure_endpoint
    vhub_peerings                                           = var.vhub_peerings
    virtual_hub_connections                                 = var.virtual_hub_connections
    virtual_hub_er_gateway_connections                      = var.virtual_hub_er_gateway_connections
    virtual_hub_route_table_routes                          = var.virtual_hub_route_table_routes
    virtual_hub_route_tables                                = var.virtual_hub_route_tables
    virtual_hubs                                            = var.virtual_hubs
    virtual_network_gateway_connections                     = var.virtual_network_gateway_connections
    virtual_network_gateways                                = var.virtual_network_gateways
    virtual_wans                                            = var.virtual_wans
    vnet_peerings                                           = var.vnet_peerings
    vnet_peerings_v1                                        = var.vnet_peerings_v1
    vnets                                                   = var.vnets
    virtual_subnets                                         = var.virtual_subnets
    vpn_gateway_connections                                 = var.vpn_gateway_connections
    vpn_gateway_nat_rules                                   = var.vpn_gateway_nat_rules
    vpn_sites                                               = var.vpn_sites
  }

  palo_alto = {
    cloudngfws = var.palo_alto_cloudngfws
  }

  security = {
    disk_encryption_sets                  = var.disk_encryption_sets
    keyvault_managed_hsms                 = var.keyvault_managed_hsms
    dynamic_keyvault_secrets              = var.dynamic_keyvault_secrets
    keyvault_certificate_issuers          = var.keyvault_certificate_issuers
    keyvault_certificate_requests         = var.keyvault_certificate_requests
    keyvault_access_policies_azuread_apps = var.keyvault_access_policies_azuread_apps
    keyvault_keys                         = var.keyvault_keys
    keyvault_certificates                 = var.keyvault_certificates
    lighthouse_definitions                = var.lighthouse_definitions
    sentinel                              = var.sentinel
    sentinel_automation_rules             = var.sentinel_automation_rules
    sentinel_watchlists                   = var.sentinel_watchlists
    sentinel_watchlist_items              = var.sentinel_watchlist_items
    sentinel_ar_fusions                   = var.sentinel_ar_fusions
    sentinel_ar_ml_behavior_analytics     = var.sentinel_ar_ml_behavior_analytics
    sentinel_ar_ms_security_incidents     = var.sentinel_ar_ms_security_incidents
    sentinel_ar_scheduled                 = var.sentinel_ar_scheduled
    sentinel_dc_aad                       = var.sentinel_dc_aad
    sentinel_dc_app_security              = var.sentinel_dc_app_security
    sentinel_dc_aws                       = var.sentinel_dc_aws
    sentinel_dc_azure_threat_protection   = var.sentinel_dc_azure_threat_protection
    sentinel_dc_ms_threat_protection      = var.sentinel_dc_ms_threat_protection
    sentinel_dc_office_365                = var.sentinel_dc_office_365
    sentinel_dc_security_center           = var.sentinel_dc_security_center
    sentinel_dc_threat_intelligence       = var.sentinel_dc_threat_intelligence

  }

  shared_services = {
    automations                               = var.automations
    automation_powershell72_module            = var.automation_powershell72_module
    automation_schedules                      = var.automation_schedules
    automation_runbooks                       = var.automation_runbooks
    automation_log_analytics_links            = var.automation_log_analytics_links
    consumption_budgets                       = var.consumption_budgets
    image_definitions                         = var.image_definitions
    log_analytics_storage_insights            = var.log_analytics_storage_insights
    log_analytics_extensions                  = var.log_analytics_extensions
    management_locks                          = var.management_locks
    monitor_action_groups                     = var.monitor_action_groups
    monitor_autoscale_settings                = var.monitor_autoscale_settings
    monitoring                                = var.monitoring
    monitor_metric_alert                      = var.monitor_metric_alert
    monitor_activity_log_alert                = var.monitor_activity_log_alert
    monitor_private_link_scopes               = var.monitor_private_link_scopes
    monitor_data_collection_endpoints         = var.monitor_data_collection_endpoints
    monitor_data_collection_rules             = var.monitor_data_collection_rules
    monitor_data_collection_rule_associations = var.monitor_data_collection_rule_associations
    monitor_workspaces                        = var.monitor_workspaces
    packer_build                              = var.packer_build
    packer_service_principal                  = var.packer_service_principal
    recovery_vaults                           = var.recovery_vaults
    shared_image_galleries                    = var.shared_image_galleries
  }
  storage = {
    netapp_accounts                 = var.netapp_accounts
    storage_account_blobs           = var.storage_account_blobs
    storage_account_file_shares     = var.storage_account_file_shares
    storage_account_queues          = var.storage_account_queues
    storage_account_static_websites = var.storage_account_static_websites
    storage_containers              = var.storage_containers

  }
  webapp = {
    azurerm_application_insights                      = var.azurerm_application_insights
    azurerm_application_insights_analytics_item       = var.azurerm_application_insights_analytics_item
    azurerm_application_insights_api_key              = var.azurerm_application_insights_api_key
    azurerm_application_insights_smart_detection_rule = var.azurerm_application_insights_smart_detection_rule
    azurerm_application_insights_workbook             = var.azurerm_application_insights_workbook
    azurerm_application_insights_workbook_template    = var.azurerm_application_insights_workbook_template
    azurerm_application_insights_web_test             = var.azurerm_application_insights_web_test
    azurerm_application_insights_standard_web_test    = var.azurerm_application_insights_standard_web_test
    app_service_environments                          = var.app_service_environments
    app_service_environments_v3                       = var.app_service_environments_v3
    linux_function_apps                               = var.linux_function_apps
    function_app_flex_consumptions                    = var.function_app_flex_consumptions
    linux_web_apps                                    = var.linux_web_apps

    service_plans         = var.service_plans
    static_sites          = var.static_sites
    windows_function_apps = var.windows_function_apps
    windows_web_apps      = var.windows_web_apps
  }
  data_factory = {
    data_factory                                 = var.data_factory
    data_factory_pipeline                        = var.data_factory_pipeline
    data_factory_trigger_schedule                = var.data_factory_trigger_schedule
    data_factory_integration_runtime_azure_ssis  = var.data_factory_integration_runtime_azure_ssis
    data_factory_integration_runtime_self_hosted = var.data_factory_integration_runtime_self_hosted
    datasets = {
      azure_blob                          = var.data_factory_dataset_azure_blob
      cosmosdb_sqlapi                     = var.data_factory_dataset_cosmosdb_sqlapi
      delimited_text                      = var.data_factory_dataset_delimited_text
      http                                = var.data_factory_dataset_http
      json                                = var.data_factory_dataset_json
      mysql                               = var.data_factory_dataset_mysql
      postgresql                          = var.data_factory_dataset_postgresql
      sql_server_table                    = var.data_factory_dataset_sql_server_table
      data_factory_dataset_delimited_text = var.data_factory_dataset_delimited_text
    }
    linked_services = {
      azure_blob_storage = var.data_factory_linked_service_azure_blob_storage
      cosmosdb           = var.data_factory_linked_service_cosmosdb
      web                = var.data_factory_linked_service_web
      mysql              = var.data_factory_linked_service_mysql
      postgresql         = var.data_factory_linked_service_postgresql
      sql_server         = var.data_factory_linked_service_sql_server
      azure_databricks   = var.data_factory_linked_service_azure_databricks
    }
  }
  logic_app = {
    integration_service_environment = var.integration_service_environment
    logic_app_action_custom         = var.logic_app_action_custom
    logic_app_action_http           = var.logic_app_action_http
    logic_app_integration_account   = var.logic_app_integration_account
    # logic_app_integration_account_certificate  = var.logic_app_integration_account_certificate
    # logic_app_integration_account_session  = var.logic_app_integration_account_session
    logic_app_trigger_custom       = var.logic_app_trigger_custom
    logic_app_trigger_http_request = var.logic_app_trigger_http_request
    logic_app_trigger_recurrence   = var.logic_app_trigger_recurrence
    logic_app_workflow             = var.logic_app_workflow
    logic_app_standard             = var.logic_app_standard
  }
  identity = {
    active_directory_domain_service             = var.active_directory_domain_service
    active_directory_domain_service_replica_set = var.active_directory_domain_service_replica_set
  }
  apim = {
    api_management                                 = var.api_management
    api_management_api                             = var.api_management_api
    api_management_logger                          = var.api_management_logger
    api_management_api_diagnostic                  = var.api_management_api_diagnostic
    api_management_api_operation                   = var.api_management_api_operation
    api_management_backend                         = var.api_management_backend
    api_management_ai_backend                      = var.api_management_ai_backend
    api_management_backend_pool                    = var.api_management_backend_pool
    api_management_api_policy                      = var.api_management_api_policy
    api_management_api_operation_tag               = var.api_management_api_operation_tag
    api_management_api_operation_policy            = var.api_management_api_operation_policy
    api_management_certificate                     = var.api_management_certificate
    api_management_custom_domain                   = var.api_management_custom_domain
    api_management_diagnostic                      = var.api_management_diagnostic
    api_management_user                            = var.api_management_user
    api_management_gateway                         = var.api_management_gateway
    api_management_gateway_api                     = var.api_management_gateway_api
    api_management_group                           = var.api_management_group
    api_management_subscription                    = var.api_management_subscription
    api_management_product                         = var.api_management_product
    api_management_named_value                     = var.api_management_named_value
    api_management_api_release                     = var.api_management_api_release
    api_management_api_schema                      = var.api_management_api_schema
    api_management_api_tag                         = var.api_management_api_tag
    api_management_api_tag_description             = var.api_management_api_tag_description
    api_management_api_version_set                 = var.api_management_api_version_set
    api_management_gateway_certificate_authority   = var.api_management_gateway_certificate_authority
    api_management_gateway_host_name_configuration = var.api_management_gateway_host_name_configuration
    api_management_global_schema                   = var.api_management_global_schema
    api_management_group_user                      = var.api_management_group_user
    api_management_policy                          = var.api_management_policy
    api_management_policy_fragment                 = var.api_management_policy_fragment
    api_management_product_api                     = var.api_management_product_api
    api_management_product_group                   = var.api_management_product_group
    api_management_product_tag                     = var.api_management_product_tag
    api_management_redis_cache                     = var.api_management_redis_cache
    api_management_standalone_gateway              = var.api_management_standalone_gateway
    api_management_tag                             = var.api_management_tag
    api_management_authorization_server            = var.api_management_authorization_server
    api_management_email_template                  = var.api_management_email_template
    api_management_identity_provider_aad           = var.api_management_identity_provider_aad
    api_management_identity_provider_aadb2c        = var.api_management_identity_provider_aadb2c
    api_management_identity_provider_facebook      = var.api_management_identity_provider_facebook
    api_management_identity_provider_google        = var.api_management_identity_provider_google
    api_management_identity_provider_microsoft     = var.api_management_identity_provider_microsoft
    api_management_identity_provider_twitter       = var.api_management_identity_provider_twitter
    api_management_notification_recipient_email    = var.api_management_notification_recipient_email
    api_management_notification_recipient_user     = var.api_management_notification_recipient_user
    api_management_openid_connect_provider         = var.api_management_openid_connect_provider
    api_management_workspace                       = var.api_management_workspace
    api_management_workspace_api_version_set       = var.api_management_workspace_api_version_set
    api_management_workspace_certificate           = var.api_management_workspace_certificate
    api_management_workspace_named_value           = var.api_management_workspace_named_value
    api_management_workspace_policy                = var.api_management_workspace_policy
    api_management_workspace_policy_fragment       = var.api_management_workspace_policy_fragment
    api_management_product_policy                  = var.api_management_product_policy
  }
  integration = {
    api_center = var.api_center
  }
  purview = {
    purview_accounts = var.purview_accounts
  }
  maps = {
    maps_accounts = var.maps_accounts
  }

  iot = {
    digital_twins_instances             = var.digital_twins_instances
    digital_twins_endpoint_eventhubs    = var.digital_twins_endpoint_eventhubs
    digital_twins_endpoint_eventgrids   = var.digital_twins_endpoint_eventgrids
    digital_twins_endpoint_servicebuses = var.digital_twins_endpoint_servicebuses
    iot_hub                             = var.iot_hub
    iot_hub_consumer_groups             = var.iot_hub_consumer_groups
    iot_hub_certificate                 = var.iot_hub_certificate
    iot_hub_shared_access_policy        = var.iot_hub_shared_access_policy
    iot_hub_dps                         = var.iot_hub_dps
    iot_dps_certificate                 = var.iot_dps_certificate
    iot_dps_shared_access_policy        = var.iot_dps_shared_access_policy
    iot_security_solution               = var.iot_security_solution
    iot_security_device_group           = var.iot_security_device_group
    iot_central_application             = var.iot_central_application
  }
  powerbi_embedded = var.powerbi_embedded

  dashboards = {
    grafana = var.grafana
  }


  load_test = var.load_test

  pim = var.pim

  preview_features = var.preview_features

  maintenance = {
    maintenance_configuration              = var.maintenance_configuration
    maintenance_assignment_virtual_machine = var.maintenance_assignment_virtual_machine
    maintenance_assignment_dynamic_scope   = var.maintenance_assignment_dynamic_scope
  }
  search_services = {
    search_services = var.search_services
  }
}
