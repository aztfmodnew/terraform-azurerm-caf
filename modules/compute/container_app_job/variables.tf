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
  description = "Azure region where the Container App Job will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Container App Job will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Container App Job will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "container_app_environment_id" {
  description = "Optional pre-resolved Container App Environment ID passed from the root module."
  type        = string
  default     = null
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (managed_identities, container_app_environments)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Container App Job. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Container App Job (passed through azurecaf_name).
      - container_app_environment_id - (Optional) Direct ID of the Container App Environment.
      - container_app_environment_key - (Optional) CAF key in remote_objects.container_app_environments.
      - container_app_environment_lz_key / lz_key - (Optional) Landing zone key for cross-LZ lookup.
      - replica_timeout_in_seconds - (Required) Maximum time in seconds a replica is allowed to run.
      - replica_retry_limit - (Optional) Maximum number of retries before failing the job.
      - workload_profile_name - (Optional) Workload profile name inside the Container App Environment.
      - manual_trigger_config - (Optional) Manual trigger configuration (parallelism, replica_completion_count).
      - schedule_trigger_config - (Optional) Cron schedule trigger configuration (cron_expression, parallelism, replica_completion_count).
      - event_trigger_config - (Optional) Event-driven KEDA trigger configuration (parallelism, replica_completion_count, scale).
      - template - (Required) Container job template (container, init_container, volume).
      - identity - (Optional) Managed identity configuration (type, identity_ids, managed_identity_keys, remote).
      - registry - (Optional) List of container registry credentials (server, username, password_secret_name, identity).
      - secret - (Optional) List of secrets (name, value, key_vault_secret_id, identity).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                             = string
    container_app_environment_id     = optional(string)
    container_app_environment_key    = optional(string)
    container_app_environment_lz_key = optional(string)
    lz_key                           = optional(string)
    replica_timeout_in_seconds       = number
    replica_retry_limit              = optional(number)
    workload_profile_name            = optional(string)
    manual_trigger_config = optional(object({
      parallelism              = optional(number)
      replica_completion_count = optional(number)
    }))
    schedule_trigger_config = optional(object({
      cron_expression          = string
      parallelism              = optional(number)
      replica_completion_count = optional(number)
    }))
    event_trigger_config = optional(object({
      parallelism              = optional(number)
      replica_completion_count = optional(number)
      scale = optional(object({
        max_executions              = optional(number)
        min_executions              = optional(number)
        polling_interval_in_seconds = optional(number)
        rules = optional(list(object({
          name             = string
          custom_rule_type = string
          metadata         = map(string)
          identity_id      = optional(string)
          authentication = optional(list(object({
            secret_name       = string
            trigger_parameter = string
          })), [])
        })), [])
      }))
    }))
    template = object({
      container = list(object({
        name    = string
        image   = string
        cpu     = number
        memory  = string
        args    = optional(list(string))
        command = optional(list(string))
        env = optional(list(object({
          name        = string
          secret_name = optional(string)
          value       = optional(string)
        })), [])
        liveness_probe = optional(list(object({
          port                    = number
          transport               = string
          failure_count_threshold = optional(number)
          host                    = optional(string)
          initial_delay           = optional(number)
          interval_seconds        = optional(number)
          path                    = optional(string)
          timeout                 = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })), [])
        })), [])
        readiness_probe = optional(list(object({
          port                    = number
          transport               = string
          failure_count_threshold = optional(number)
          host                    = optional(string)
          initial_delay           = optional(number)
          interval_seconds        = optional(number)
          path                    = optional(string)
          success_count_threshold = optional(number)
          timeout                 = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })), [])
        })), [])
        startup_probe = optional(list(object({
          port                    = number
          transport               = string
          failure_count_threshold = optional(number)
          host                    = optional(string)
          initial_delay           = optional(number)
          interval_seconds        = optional(number)
          path                    = optional(string)
          timeout                 = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })), [])
        })), [])
        volume_mounts = optional(list(object({
          name     = string
          path     = string
          sub_path = optional(string)
        })), [])
      }))
      init_container = optional(list(object({
        name    = string
        image   = string
        cpu     = optional(number)
        memory  = optional(string)
        args    = optional(list(string))
        command = optional(list(string))
        env = optional(list(object({
          name        = string
          secret_name = optional(string)
          value       = optional(string)
        })), [])
        volume_mounts = optional(list(object({
          name     = string
          path     = string
          sub_path = optional(string)
        })), [])
      })), [])
      volume = optional(list(object({
        name          = string
        storage_name  = optional(string)
        storage_type  = optional(string)
        mount_options = optional(string)
      })), [])
    })
    identity = optional(object({
      type                  = string
      identity_ids          = optional(list(string))
      managed_identity_keys = optional(list(string))
      remote = optional(map(object({
        managed_identity_keys = optional(list(string))
      })))
    }))
    registry = optional(list(object({
      server               = string
      username             = optional(string)
      password_secret_name = optional(string)
      identity             = optional(string)
    })), [])
    secret = optional(list(object({
      name                = string
      value               = optional(string)
      key_vault_secret_id = optional(string)
      identity            = optional(string)
    })), [])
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
    condition     = var.settings.replica_timeout_in_seconds >= 1
    error_message = "settings.replica_timeout_in_seconds must be at least 1."
  }

  validation {
    condition     = length(var.settings.template.container) > 0
    error_message = "settings.template.container must define at least one container."
  }

  validation {
    condition = (
      (var.settings.manual_trigger_config != null ? 1 : 0) +
      (var.settings.schedule_trigger_config != null ? 1 : 0) +
      (var.settings.event_trigger_config != null ? 1 : 0)
    ) == 1
    error_message = "Exactly one of manual_trigger_config, schedule_trigger_config, or event_trigger_config must be specified."
  }
}
