resource "azurerm_function_app_flex_consumption" "func" {
  name                                           = azurecaf_name.faflex.result
  location                                       = local.location
  resource_group_name                            = local.resource_group_name
  service_plan_id                                = local.service_plan_id
  storage_container_type                         = var.settings.storage_container_type
  storage_container_endpoint                     = var.settings.storage_container_endpoint
  storage_authentication_type                    = var.settings.storage_authentication_type
  storage_access_key                             = var.settings.storage_access_key
  storage_user_assigned_identity_id              = var.settings.storage_user_assigned_identity_id
  runtime_name                                   = var.settings.runtime_name
  runtime_version                                = var.settings.runtime_version
  instance_memory_in_mb                          = var.settings.instance_memory_in_mb
  maximum_instance_count                         = var.settings.maximum_instance_count
  http_concurrency                               = var.settings.http_concurrency
  https_only                                     = var.settings.https_only
  enabled                                        = var.settings.enabled
  public_network_access_enabled                  = var.settings.public_network_access_enabled
  client_certificate_enabled                     = var.settings.client_certificate_enabled
  client_certificate_mode                        = var.settings.client_certificate_mode
  client_certificate_exclusion_paths             = var.settings.client_certificate_exclusion_paths
  webdeploy_publish_basic_authentication_enabled = var.settings.webdeploy_publish_basic_authentication_enabled
  virtual_network_subnet_id                      = local.virtual_network_subnet_id
  app_settings                                   = var.settings.app_settings
  tags                                           = local.tags

  site_config {
    application_insights_connection_string = var.settings.site_config.application_insights_connection_string
    application_insights_key               = var.settings.site_config.application_insights_key
    health_check_path                      = var.settings.site_config.health_check_path
    health_check_eviction_time_in_min      = var.settings.site_config.health_check_eviction_time_in_min
    http2_enabled                          = var.settings.site_config.http2_enabled
    minimum_tls_version                    = var.settings.site_config.minimum_tls_version
    scm_minimum_tls_version                = var.settings.site_config.scm_minimum_tls_version
    ip_restriction_default_action          = var.settings.site_config.ip_restriction_default_action
    scm_ip_restriction_default_action      = var.settings.site_config.scm_ip_restriction_default_action
    scm_use_main_ip_restriction            = var.settings.site_config.scm_use_main_ip_restriction
    vnet_route_all_enabled                 = var.settings.site_config.vnet_route_all_enabled
    websockets_enabled                     = var.settings.site_config.websockets_enabled
  }

  dynamic "always_ready" {
    for_each = var.settings.always_ready
    content {
      name           = always_ready.value.name
      instance_count = always_ready.value.instance_count
    }
  }

  dynamic "identity" {
    for_each = var.settings.identity == null ? [] : [var.settings.identity]
    content {
      type         = identity.value.type
      identity_ids = length(local.managed_identities) > 0 ? local.managed_identities : null
    }
  }

  dynamic "connection_string" {
    for_each = var.settings.connection_string
    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }

  dynamic "sticky_settings" {
    for_each = var.settings.sticky_settings == null ? [] : [var.settings.sticky_settings]
    content {
      app_setting_names       = sticky_settings.value.app_setting_names
      connection_string_names = sticky_settings.value.connection_string_names
    }
  }

  dynamic "timeouts" {
    for_each = var.settings.timeouts == null ? [] : [var.settings.timeouts]
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}
