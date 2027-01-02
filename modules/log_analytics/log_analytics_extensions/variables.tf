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
  description = "Azure region for Log Analytics Clusters and Query Packs."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object for Log Analytics sub-resources."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Resource group name for Log Analytics sub-resources."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from global_settings and the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (log_analytics, storage_accounts, managed_identities)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Log Analytics Workspace sub-resources & extensions (Cluster + CMK, Data Export Rules, Linked Storage Accounts, Query Packs + Queries, Saved Searches, Workspace Tables, Custom Log & Microsoft Tables, Windows Event & Performance Counter Data Sources). Undeclared attributes are ignored by Terraform.
  DESCRIPTION
  type = object({
    workspace_id         = optional(string)
    workspace_name       = optional(string)
    log_analytics_key    = optional(string)
    log_analytics_lz_key = optional(string)
    lz_key               = optional(string)

    clusters = optional(map(object({
      name    = string
      size_gb = optional(number)
      identity = object({
        type         = string
        identity_ids = optional(list(string))
      })
      key_vault_key_id = optional(string)
      tags             = optional(map(string))
    })), {})

    data_export_rules = optional(map(object({
      name                    = string
      destination_resource_id = string
      table_names             = list(string)
      enabled                 = optional(bool)
    })), {})

    linked_storage_accounts = optional(map(object({
      data_source_type     = string
      storage_account_ids  = optional(list(string), [])
      storage_account_keys = optional(list(string), [])
      lz_key               = optional(string)
    })), {})

    query_packs = optional(map(object({
      name = string
      tags = optional(map(string))
    })), {})

    query_pack_queries = optional(map(object({
      name                     = optional(string)
      query_pack_id            = optional(string)
      query_pack_key           = optional(string)
      display_name             = string
      body                     = string
      description              = optional(string)
      categories               = optional(list(string))
      resource_types           = optional(list(string))
      solutions                = optional(list(string))
      additional_settings_json = optional(string)
      tags                     = optional(map(string))
    })), {})

    saved_searches = optional(map(object({
      name                = string
      category            = string
      display_name        = string
      query               = string
      function_alias      = optional(string)
      function_parameters = optional(list(string))
      tags                = optional(map(string))
    })), {})

    workspace_tables = optional(map(object({
      name                    = string
      plan                    = optional(string)
      retention_in_days       = optional(number)
      total_retention_in_days = optional(number)
    })), {})

    workspace_table_custom_logs = optional(map(object({
      name                    = string
      display_name            = optional(string)
      description             = optional(string)
      plan                    = optional(string)
      retention_in_days       = optional(number)
      total_retention_in_days = optional(number)
      column = list(object({
        name         = string
        type         = string
        display_name = optional(string)
        description  = optional(string)
      }))
    })), {})

    workspace_table_microsofts = optional(map(object({
      name                    = string
      display_name            = optional(string)
      description             = optional(string)
      labels                  = optional(list(string))
      retention_in_days       = optional(number)
      total_retention_in_days = optional(number)
      column = optional(list(object({
        name               = string
        type               = string
        display_name       = optional(string)
        description        = optional(string)
        display_by_default = optional(bool)
        hidden             = optional(bool)
      })), [])
    })), {})

    datasource_windows_events = optional(map(object({
      name           = string
      event_log_name = string
      event_types    = list(string)
    })), {})

    datasource_windows_performance_counters = optional(map(object({
      name             = string
      object_name      = string
      instance_name    = string
      counter_name     = string
      interval_seconds = number
    })), {})

    tags = optional(map(string))
  })
}
