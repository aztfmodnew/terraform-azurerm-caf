variable "global_settings" {
  description = "Global settings object for the CAF deployment."
  type        = any
}

variable "client_config" {
  description = "Client configuration object for the current landing zone."
  type        = any
  default     = {}
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (azure_container_registries)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Azure Container Registry Cache Rule and optional Credential Set. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the cache rule (passed through azurecaf_name).
      - container_registry_id / container_registry_key / container_registry_lz_key / lz_key - (Required) Target ACR reference.
      - source_repo - (Required) Source repository path (e.g. docker.io/library/nginx).
      - target_repo - (Required) Target repository path inside ACR (e.g. cache/nginx).
      - credential_set_id - (Optional) Existing ACR credential set ID for authenticated upstream registries.
      - credential_set - (Optional) Inline ACR credential set to create and bind (name, login_server, identity, authentication_credentials).
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                      = string
    container_registry_id     = optional(string)
    container_registry_key    = optional(string)
    container_registry_lz_key = optional(string)
    lz_key                    = optional(string)
    source_repo               = string
    target_repo               = string
    credential_set_id         = optional(string)
    credential_set = optional(object({
      name         = string
      login_server = string
      identity = object({
        type = string
      })
      authentication_credentials = object({
        username_secret_id = string
        password_secret_id = string
      })
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = trimspace(var.settings.name) != "" && trimspace(var.settings.source_repo) != "" && trimspace(var.settings.target_repo) != ""
    error_message = "settings.name, settings.source_repo, and settings.target_repo must not be empty."
  }

  validation {
    condition     = var.settings.container_registry_id != null || var.settings.container_registry_key != null
    error_message = "Either settings.container_registry_id or settings.container_registry_key must be provided."
  }
}
