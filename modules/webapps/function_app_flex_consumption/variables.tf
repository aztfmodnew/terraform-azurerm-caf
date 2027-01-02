variable "global_settings" {
  description = "Global settings object for the CAF deployment."
  type        = any
}

variable "client_config" {
  description = "Client configuration object for the current landing zone."
  type        = any
  default     = {}
}

variable "location" {
  description = "Azure region where the Flex Consumption Function App will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Flex Consumption Function App will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Flex Consumption Function App will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (service_plans, vnets, virtual_subnets, managed_identities, diagnostics)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Function App Flex Consumption (FC1). Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Function App (passed through azurecaf_name).
      - service_plan_id / service_plan_key / service_plan_lz_key - (Required) Backing FC1 Service Plan reference.
      - storage_container_type - (Required) Storage container type (e.g. blobContainer).
      - storage_container_endpoint - (Required) Blob container endpoint URL for deployment packages.
      - storage_authentication_type - (Required) Storage auth type (StorageAccountConnectionString, SystemAssignedIdentity, UserAssignedIdentity).
      - storage_access_key - (Optional) Storage account access key when using StorageAccountConnectionString.
      - storage_user_assigned_identity_id - (Optional) User-assigned identity ID when using UserAssignedIdentity.
      - runtime_name - (Required) Runtime stack name (dotnet-isolated, python, node, java, powershell, custom).
      - runtime_version - (Required) Runtime version string.
      - instance_memory_in_mb - (Optional) Memory per instance in MB (512, 2048, 4096).
      - maximum_instance_count - (Optional) Maximum scale-out instances (40-1000).
      - http_concurrency - (Optional) Maximum concurrent HTTP requests per instance.
      - https_only - (Optional) Enforce HTTPS-only traffic.
      - enabled - (Optional) Whether the Function App is enabled.
      - public_network_access_enabled - (Optional) Whether public network access is allowed.
      - virtual_network_subnet_id / vnet_key / subnet_key / vnet_lz_key - (Optional) VNet integration subnet reference.
      - app_settings - (Optional) Map of application settings.
      - always_ready - (Optional) List of always-ready function groups (name, instance_count).
      - identity - (Optional) Managed identity configuration (type, identity_ids, managed_identity_keys, remote).
      - site_config - (Optional) Site configuration block.
      - connection_string - (Optional) List of connection strings (name, type, value).
      - sticky_settings - (Optional) Sticky settings block (app_setting_names, connection_string_names).
      - diagnostic_profiles - (Optional) Map of CAF diagnostic profiles.
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                                           = string
    service_plan_id                                = optional(string)
    service_plan_key                               = optional(string)
    service_plan_lz_key                            = optional(string)
    storage_container_type                         = string
    storage_container_endpoint                     = string
    storage_authentication_type                    = string
    storage_access_key                             = optional(string)
    storage_user_assigned_identity_id              = optional(string)
    runtime_name                                   = string
    runtime_version                                = string
    instance_memory_in_mb                          = optional(number)
    maximum_instance_count                         = optional(number)
    http_concurrency                               = optional(number)
    https_only                                     = optional(bool)
    enabled                                        = optional(bool)
    public_network_access_enabled                  = optional(bool)
    client_certificate_enabled                     = optional(bool)
    client_certificate_mode                        = optional(string)
    client_certificate_exclusion_paths             = optional(string)
    webdeploy_publish_basic_authentication_enabled = optional(bool)
    virtual_network_subnet_id                      = optional(string)
    vnet_key                                       = optional(string)
    subnet_key                                     = optional(string)
    vnet_lz_key                                    = optional(string)
    app_settings                                   = optional(map(string))
    always_ready = optional(list(object({
      name           = string
      instance_count = optional(number)
    })), [])
    identity = optional(object({
      type                  = string
      identity_ids          = optional(list(string))
      managed_identity_keys = optional(list(string))
      remote = optional(map(object({
        managed_identity_keys = optional(list(string))
      })))
    }))
    site_config = optional(object({
      application_insights_connection_string = optional(string)
      application_insights_key               = optional(string)
      health_check_path                      = optional(string)
      health_check_eviction_time_in_min      = optional(number)
      http2_enabled                          = optional(bool)
      minimum_tls_version                    = optional(string)
      scm_minimum_tls_version                = optional(string)
      ip_restriction_default_action          = optional(string)
      scm_ip_restriction_default_action      = optional(string)
      scm_use_main_ip_restriction            = optional(bool)
      vnet_route_all_enabled                 = optional(bool)
      websockets_enabled                     = optional(bool)
    }), {})
    connection_string = optional(list(object({
      name  = string
      type  = string
      value = string
    })), [])
    sticky_settings = optional(object({
      app_setting_names       = optional(list(string))
      connection_string_names = optional(list(string))
    }))
    diagnostic_profiles = optional(any, {})
    tags                = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = trimspace(var.settings.name) != "" && (var.settings.service_plan_id != null || var.settings.service_plan_key != null)
    error_message = "settings.name and either settings.service_plan_id or settings.service_plan_key are required."
  }
}
