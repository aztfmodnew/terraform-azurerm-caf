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
  description = "Azure region where the Data Collection Rule will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Data Collection Rule will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Data Collection Rule will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (managed_identities, monitor_data_collection_endpoints, log_analytics, monitor_workspaces, event_hubs, storage_accounts)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Monitor Data Collection Rule. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Data Collection Rule (passed through azurecaf_name).
      - kind - (Optional) Kind of Data Collection Rule. Valid values: Linux, Windows, AgentDirectToStore, WorkspaceTransforms.
      - description - (Optional) Description of the Data Collection Rule.
      - data_collection_endpoint_id - (Optional) Direct resource ID of an associated Data Collection Endpoint.
      - data_collection_endpoint_key - (Optional) CAF key of a Data Collection Endpoint in remote_objects.monitor_data_collection_endpoints.
      - data_collection_endpoint_lz_key - (Optional) Landing zone key for cross-LZ Data Collection Endpoint lookup.
      - data_flow - (Required) List of data flow blocks mapping input streams to destinations.
      - destinations - (Required) Destinations block (log_analytics, monitor_account, azure_monitor_metrics, event_hub, event_hub_direct, storage_blob, storage_blob_direct, storage_table_direct).
      - data_sources - (Optional) Data sources block (performance_counter, syslog, windows_event_log, windows_firewall_log, iis_log, log_file, extension, platform_telemetry, prometheus_forwarder, data_import).
      - stream_declaration - (Optional) List of custom stream declarations with column schemas.
      - identity - (Optional) Managed identity configuration (type, identity_ids, managed_identity_keys, remote).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                            = string
    kind                            = optional(string)
    description                     = optional(string)
    data_collection_endpoint_id     = optional(string)
    data_collection_endpoint_key    = optional(string)
    data_collection_endpoint_lz_key = optional(string)
    data_flow = list(object({
      streams            = list(string)
      destinations       = list(string)
      built_in_transform = optional(string)
      output_stream      = optional(string)
      transform_kql      = optional(string)
    }))
    destinations = object({
      azure_monitor_metrics = optional(object({
        name = string
      }))
      log_analytics = optional(list(object({
        name                  = string
        workspace_resource_id = optional(string)
        log_analytics_key     = optional(string)
        lz_key                = optional(string)
      })), [])
      monitor_account = optional(list(object({
        name                  = string
        monitor_account_id    = optional(string)
        monitor_workspace_key = optional(string)
        lz_key                = optional(string)
      })), [])
      event_hub = optional(object({
        name          = string
        event_hub_id  = optional(string)
        event_hub_key = optional(string)
        lz_key        = optional(string)
      }))
      event_hub_direct = optional(object({
        name          = string
        event_hub_id  = optional(string)
        event_hub_key = optional(string)
        lz_key        = optional(string)
      }))
      storage_blob = optional(list(object({
        name                = string
        container_name      = string
        storage_account_id  = optional(string)
        storage_account_key = optional(string)
        lz_key              = optional(string)
      })), [])
      storage_blob_direct = optional(list(object({
        name                = string
        container_name      = string
        storage_account_id  = optional(string)
        storage_account_key = optional(string)
        lz_key              = optional(string)
      })), [])
      storage_table_direct = optional(list(object({
        name                = string
        table_name          = string
        storage_account_id  = optional(string)
        storage_account_key = optional(string)
        lz_key              = optional(string)
      })), [])
    })
    data_sources = optional(object({
      data_import = optional(object({
        event_hub_data_source = list(object({
          name           = string
          stream         = string
          consumer_group = optional(string)
        }))
      }))
      extension = optional(list(object({
        name               = string
        extension_name     = string
        streams            = list(string)
        extension_json     = optional(string)
        input_data_sources = optional(list(string))
      })), [])
      iis_log = optional(list(object({
        name            = string
        streams         = list(string)
        log_directories = optional(list(string))
      })), [])
      log_file = optional(list(object({
        name          = string
        file_patterns = list(string)
        format        = string
        streams       = list(string)
        settings = optional(object({
          text = object({
            record_start_timestamp_format = string
          })
        }))
      })), [])
      performance_counter = optional(list(object({
        name                          = string
        streams                       = list(string)
        sampling_frequency_in_seconds = number
        counter_specifiers            = list(string)
      })), [])
      platform_telemetry = optional(list(object({
        name    = string
        streams = list(string)
      })), [])
      prometheus_forwarder = optional(list(object({
        name    = string
        streams = list(string)
        label_include_filter = optional(list(object({
          label = string
          value = string
        })), [])
      })), [])
      syslog = optional(list(object({
        name           = string
        streams        = list(string)
        facility_names = list(string)
        log_levels     = list(string)
      })), [])
      windows_event_log = optional(list(object({
        name           = string
        streams        = list(string)
        x_path_queries = list(string)
      })), [])
      windows_firewall_log = optional(list(object({
        name    = string
        streams = list(string)
      })), [])
    }))
    stream_declaration = optional(list(object({
      stream_name = string
      column = list(object({
        name = string
        type = string
      }))
    })), [])
    identity = optional(object({
      type                  = string
      identity_ids          = optional(list(string))
      managed_identity_keys = optional(list(string))
      remote = optional(map(object({
        managed_identity_keys = optional(list(string))
      })))
    }))
    tags = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = trimspace(var.settings.name) != ""
    error_message = "settings.name must not be empty."
  }

  validation {
    condition     = length(var.settings.data_flow) > 0
    error_message = "settings.data_flow must contain at least one data flow entry."
  }

  validation {
    condition     = var.settings.kind == null || contains(["Linux", "Windows", "AgentDirectToStore", "WorkspaceTransforms"], var.settings.kind)
    error_message = "settings.kind must be one of: Linux, Windows, AgentDirectToStore, WorkspaceTransforms."
  }

  validation {
    condition     = var.settings.identity == null || contains(["SystemAssigned", "UserAssigned"], var.settings.identity.type)
    error_message = "settings.identity.type must be 'SystemAssigned' or 'UserAssigned'."
  }
}
