resource "azurerm_monitor_data_collection_rule" "dcr" {
  name                        = azurecaf_name.dcr.result
  resource_group_name         = local.resource_group_name
  location                    = local.location
  kind                        = var.settings.kind
  description                 = var.settings.description
  data_collection_endpoint_id = local.data_collection_endpoint_id
  tags                        = local.tags

  dynamic "data_flow" {
    for_each = var.settings.data_flow
    content {
      streams            = data_flow.value.streams
      destinations       = data_flow.value.destinations
      built_in_transform = data_flow.value.built_in_transform
      output_stream      = data_flow.value.output_stream
      transform_kql      = data_flow.value.transform_kql
    }
  }

  destinations {
    dynamic "azure_monitor_metrics" {
      for_each = var.settings.destinations.azure_monitor_metrics == null ? [] : [var.settings.destinations.azure_monitor_metrics]
      content {
        name = azure_monitor_metrics.value.name
      }
    }

    dynamic "log_analytics" {
      for_each = var.settings.destinations.log_analytics
      content {
        name = log_analytics.value.name
        workspace_resource_id = coalesce(
          log_analytics.value.workspace_resource_id,
          try(var.remote_objects.log_analytics[coalesce(log_analytics.value.lz_key, var.client_config.landingzone_key)][log_analytics.value.log_analytics_key].id, null)
        )
      }
    }

    dynamic "monitor_account" {
      for_each = var.settings.destinations.monitor_account
      content {
        name = monitor_account.value.name
        monitor_account_id = coalesce(
          monitor_account.value.monitor_account_id,
          try(var.remote_objects.monitor_workspaces[coalesce(monitor_account.value.lz_key, var.client_config.landingzone_key)][monitor_account.value.monitor_workspace_key].id, null)
        )
      }
    }

    dynamic "event_hub" {
      for_each = var.settings.destinations.event_hub == null ? [] : [var.settings.destinations.event_hub]
      content {
        name = event_hub.value.name
        event_hub_id = coalesce(
          event_hub.value.event_hub_id,
          try(var.remote_objects.event_hubs[coalesce(event_hub.value.lz_key, var.client_config.landingzone_key)][event_hub.value.event_hub_key].id, null)
        )
      }
    }

    dynamic "event_hub_direct" {
      for_each = var.settings.destinations.event_hub_direct == null ? [] : [var.settings.destinations.event_hub_direct]
      content {
        name = event_hub_direct.value.name
        event_hub_id = coalesce(
          event_hub_direct.value.event_hub_id,
          try(var.remote_objects.event_hubs[coalesce(event_hub_direct.value.lz_key, var.client_config.landingzone_key)][event_hub_direct.value.event_hub_key].id, null)
        )
      }
    }

    dynamic "storage_blob" {
      for_each = var.settings.destinations.storage_blob
      content {
        name           = storage_blob.value.name
        container_name = storage_blob.value.container_name
        storage_account_id = coalesce(
          storage_blob.value.storage_account_id,
          try(var.remote_objects.storage_accounts[coalesce(storage_blob.value.lz_key, var.client_config.landingzone_key)][storage_blob.value.storage_account_key].id, null)
        )
      }
    }

    dynamic "storage_blob_direct" {
      for_each = var.settings.destinations.storage_blob_direct
      content {
        name           = storage_blob_direct.value.name
        container_name = storage_blob_direct.value.container_name
        storage_account_id = coalesce(
          storage_blob_direct.value.storage_account_id,
          try(var.remote_objects.storage_accounts[coalesce(storage_blob_direct.value.lz_key, var.client_config.landingzone_key)][storage_blob_direct.value.storage_account_key].id, null)
        )
      }
    }

    dynamic "storage_table_direct" {
      for_each = var.settings.destinations.storage_table_direct
      content {
        name       = storage_table_direct.value.name
        table_name = storage_table_direct.value.table_name
        storage_account_id = coalesce(
          storage_table_direct.value.storage_account_id,
          try(var.remote_objects.storage_accounts[coalesce(storage_table_direct.value.lz_key, var.client_config.landingzone_key)][storage_table_direct.value.storage_account_key].id, null)
        )
      }
    }
  }

  dynamic "data_sources" {
    for_each = var.settings.data_sources == null ? [] : [var.settings.data_sources]
    content {
      dynamic "data_import" {
        for_each = data_sources.value.data_import == null ? [] : [data_sources.value.data_import]
        content {
          dynamic "event_hub_data_source" {
            for_each = data_import.value.event_hub_data_source
            content {
              name           = event_hub_data_source.value.name
              stream         = event_hub_data_source.value.stream
              consumer_group = event_hub_data_source.value.consumer_group
            }
          }
        }
      }

      dynamic "extension" {
        for_each = data_sources.value.extension
        content {
          name               = extension.value.name
          extension_name     = extension.value.extension_name
          streams            = extension.value.streams
          extension_json     = extension.value.extension_json
          input_data_sources = extension.value.input_data_sources
        }
      }

      dynamic "iis_log" {
        for_each = data_sources.value.iis_log
        content {
          name            = iis_log.value.name
          streams         = iis_log.value.streams
          log_directories = iis_log.value.log_directories
        }
      }

      dynamic "log_file" {
        for_each = data_sources.value.log_file
        content {
          name          = log_file.value.name
          file_patterns = log_file.value.file_patterns
          format        = log_file.value.format
          streams       = log_file.value.streams

          dynamic "settings" {
            for_each = log_file.value.settings == null ? [] : [log_file.value.settings]
            content {
              text {
                record_start_timestamp_format = settings.value.text.record_start_timestamp_format
              }
            }
          }
        }
      }

      dynamic "performance_counter" {
        for_each = data_sources.value.performance_counter
        content {
          name                          = performance_counter.value.name
          streams                       = performance_counter.value.streams
          sampling_frequency_in_seconds = performance_counter.value.sampling_frequency_in_seconds
          counter_specifiers            = performance_counter.value.counter_specifiers
        }
      }

      dynamic "platform_telemetry" {
        for_each = data_sources.value.platform_telemetry
        content {
          name    = platform_telemetry.value.name
          streams = platform_telemetry.value.streams
        }
      }

      dynamic "prometheus_forwarder" {
        for_each = data_sources.value.prometheus_forwarder
        content {
          name    = prometheus_forwarder.value.name
          streams = prometheus_forwarder.value.streams

          dynamic "label_include_filter" {
            for_each = prometheus_forwarder.value.label_include_filter
            content {
              label = label_include_filter.value.label
              value = label_include_filter.value.value
            }
          }
        }
      }

      dynamic "syslog" {
        for_each = data_sources.value.syslog
        content {
          name           = syslog.value.name
          streams        = syslog.value.streams
          facility_names = syslog.value.facility_names
          log_levels     = syslog.value.log_levels
        }
      }

      dynamic "windows_event_log" {
        for_each = data_sources.value.windows_event_log
        content {
          name           = windows_event_log.value.name
          streams        = windows_event_log.value.streams
          x_path_queries = windows_event_log.value.x_path_queries
        }
      }

      dynamic "windows_firewall_log" {
        for_each = data_sources.value.windows_firewall_log
        content {
          name    = windows_firewall_log.value.name
          streams = windows_firewall_log.value.streams
        }
      }
    }
  }

  dynamic "stream_declaration" {
    for_each = var.settings.stream_declaration
    content {
      stream_name = stream_declaration.value.stream_name

      dynamic "column" {
        for_each = stream_declaration.value.column
        content {
          name = column.value.name
          type = column.value.type
        }
      }
    }
  }

  dynamic "identity" {
    for_each = var.settings.identity == null ? [] : [var.settings.identity]
    content {
      type         = identity.value.type
      identity_ids = length(local.managed_identities) > 0 ? local.managed_identities : null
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
