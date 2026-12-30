variable "provider_azurerm_features_api_management" {
  default = {
    purge_soft_delete_on_destroy         = true
    recover_soft_deleted_api_managements = true
  }
}

variable "provider_azurerm_features_application_insights" {
  default = {
    disable_generated_rule = false
  }
}

variable "provider_azurerm_features_cognitive_account" {
  default = {
    purge_soft_delete_on_destroy = true
  }
}

variable "provider_azurerm_features_keyvault" {
  default = {
    purge_soft_delete_on_destroy               = true # for CI....
    purge_soft_deleted_certificates_on_destroy = false
    purge_soft_deleted_keys_on_destroy         = false
    purge_soft_deleted_secrets_on_destroy      = false
    recover_soft_deleted_certificates          = true
    recover_soft_deleted_key_vaults            = true
    recover_soft_deleted_keys                  = true
    recover_soft_deleted_secrets               = true
  }
}

variable "provider_azurerm_features_log_analytics_workspace" {
  default = {
    permanently_delete_on_destroy = true
  }
}

variable "provider_azurerm_features_recovery_service" {
  default = {
    vm_backup_stop_protection_and_retain_data_on_destroy = false
    purge_protected_items_from_vault_on_destroy          = true # for CI ....
  }
}

variable "provider_azurerm_features_recovery_services_vault" {
  default = {
    recover_soft_deleted_backup_protected_vm = false
  }
}

variable "provider_azurerm_features_resource_group" {
  default = {
    prevent_deletion_if_contains_resources = false
  }
}

variable "provider_azurerm_features_netapp" {
  description = "NetApp volume deletion protection. Disable only for disposable test volumes."
  type = object({
    prevent_volume_destruction = optional(bool, true)
  })
  default = {}
}

variable "provider_azurerm_features_template_deployment" {
  default = {
    delete_nested_items_during_deletion = false
  }
}

variable "provider_azurerm_resource_providers_to_register" {
  description = "Additional resource provider namespaces to register through AzureRM. Empty by default."
  type        = list(string)
  default     = []
}

variable "provider_azurerm_features_virtual_machine" {
  default = {
    delete_os_disk_on_deletion     = true
    graceful_shutdown              = false
    skip_shutdown_and_force_delete = true # for CI.....
  }
}

variable "provider_azurerm_features_virtual_machine_scale_set" {
  default = {
    force_delete                  = true # for CI ....
    roll_instances_when_required  = true
    scale_to_zero_before_deletion = true
  }
}

variable "provider_azurerm_features_databricks_workspace" {
  default = {
    force_delete = true
  }
}
