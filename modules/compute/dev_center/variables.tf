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
  description = "Azure region where the Dev Center will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Dev Center will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Dev Center will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from global_settings and the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (managed_identities, vnets, virtual_subnets, shared_image_galleries)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for Microsoft Dev Center / Dev Box (all 10 Dev Center resources). Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Dev Center (passed through azurecaf_name).
      - project_catalog_item_sync_enabled - (Optional) Sync catalog items at project level.
      - identity - (Optional) Managed identity configuration (type, identity_ids, managed_identity_keys, remote).
      - network_connections - (Optional) Map of Dev Center Network Connections.
      - attached_networks - (Optional) Map of Attached Networks referencing network_connections or raw IDs.
      - catalogs - (Optional) Map of Dev Center Catalogs (catalog_github or catalog_adogit).
      - dev_box_definitions - (Optional) Map of Dev Box Definitions.
      - environment_types - (Optional) Map of Dev Center Environment Types.
      - galleries - (Optional) Map of Shared Image Gallery attachments.
      - projects - (Optional) Map of Dev Center Projects.
      - project_environment_types - (Optional) Map of Project Environment Types.
      - project_pools - (Optional) Map of Dev Box Project Pools.
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                              = string
    project_catalog_item_sync_enabled = optional(bool)
    identity = optional(object({
      type                  = string
      identity_ids          = optional(list(string))
      managed_identity_keys = optional(list(string))
      remote = optional(map(object({
        managed_identity_keys = optional(list(string))
      })))
    }))
    network_connections = optional(map(object({
      name              = string
      domain_join_type  = string
      subnet_id         = optional(string)
      vnet_key          = optional(string)
      subnet_key        = optional(string)
      lz_key            = optional(string)
      domain_name       = optional(string)
      domain_username   = optional(string)
      domain_password   = optional(string)
      organization_unit = optional(string)
      tags              = optional(map(string))
    })), {})
    attached_networks = optional(map(object({
      name                   = string
      network_connection_id  = optional(string)
      network_connection_key = optional(string)
    })), {})
    catalogs = optional(map(object({
      name = string
      catalog_github = optional(object({
        branch            = string
        key_vault_key_url = string
        path              = string
        uri               = string
      }))
      catalog_adogit = optional(object({
        branch            = string
        key_vault_key_url = string
        path              = string
        uri               = string
      }))
    })), {})
    dev_box_definitions = optional(map(object({
      name                      = string
      image_reference_id        = string
      sku_name                  = string
      hibernate_support_enabled = optional(bool)
      tags                      = optional(map(string))
    })), {})
    environment_types = optional(map(object({
      name = string
      tags = optional(map(string))
    })), {})
    galleries = optional(map(object({
      name              = string
      shared_gallery_id = optional(string)
      gallery_key       = optional(string)
      lz_key            = optional(string)
    })), {})
    projects = optional(map(object({
      name                       = string
      description                = optional(string)
      maximum_dev_boxes_per_user = optional(number)
      identity = optional(object({
        type         = string
        identity_ids = optional(list(string))
      }))
      tags = optional(map(string))
    })), {})
    project_environment_types = optional(map(object({
      name                          = optional(string)
      environment_type_key          = optional(string)
      project_key                   = string
      deployment_target_id          = string
      creator_role_assignment_roles = optional(list(string))
      identity = object({
        type         = string
        identity_ids = optional(list(string))
      })
      user_role_assignment = optional(list(object({
        user_id = string
        roles   = list(string)
      })), [])
      tags = optional(map(string))
    })), {})
    project_pools = optional(map(object({
      name                                    = string
      project_key                             = string
      dev_box_definition_name                 = optional(string)
      dev_box_definition_key                  = optional(string)
      dev_center_attached_network_name        = optional(string)
      attached_network_key                    = optional(string)
      local_administrator_enabled             = bool
      single_sign_on_enabled                  = optional(bool)
      stop_on_disconnect_grace_period_minutes = optional(number)
      managed_virtual_network_regions         = optional(list(string))
      tags                                    = optional(map(string))
    })), {})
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
}
