variable "global_settings" {
  description = "Global settings object."
  type        = any
}

variable "client_config" {
  description = "Client configuration object."
  type        = any
}

variable "settings" {
  description = <<DESCRIPTION
Settings for an Azure Monitor Private Link Scope (AMPLS), its scoped services, and its private endpoints:
- name (Required): Logical scope name passed to CAF naming. Changing the generated name forces a new scope.
- resource_group_key (Optional): Key of the resource group in the current landing zone.
- resource_group (Optional): Resource group reference. name is a direct name; key and lz_key select a resource group from remote_objects (lz_key defaults to the current landing zone).
- resource_group_name (Optional): Direct resource group name. Takes precedence over resource_group and resource_group_key.
- location (Optional): Azure region used by the private endpoints. Defaults to the resource group location, then the global default region.
- ingestion_access_mode (Optional): Open or PrivateOnly. Defaults to Open.
- query_access_mode (Optional): Open or PrivateOnly. Defaults to Open.
- tags (Optional): Scope tags. Defaults to {}.
- scoped_services (Optional): Map of services linked to the scope. Defaults to {}. Each entry supports:
  - name (Required): Logical scoped-service name passed to CAF naming.
  - linked_resource_id (Optional): Direct ID of a Log Analytics workspace, Application Insights component, or Data Collection Endpoint. Takes precedence over the references below.
  - log_analytics (Optional): key and optional lz_key of a Log Analytics workspace in remote_objects.
  - application_insights (Optional): key and optional lz_key of an Application Insights component in remote_objects.
  - timeouts (Optional): create, read, and delete timeouts.
- private_endpoints (Optional): Map of private endpoint settings forwarded unchanged to the private endpoint module, which owns their schema (an untyped any attribute so that entries may differ in shape). Each entry requires name, private_service_connection.name, and either subnet_id, virtual_subnet_key, or vnet_key with subnet_key. The azuremonitor subresource is always applied. Defaults to {}.
- timeouts (Optional): Scope create, read, update, and delete timeouts.
Attributes that are not declared are silently ignored by Terraform's type conversion.
DESCRIPTION
  type = object({
    name                  = string
    resource_group_key    = optional(string)
    resource_group_name   = optional(string)
    location              = optional(string)
    ingestion_access_mode = optional(string, "Open")
    query_access_mode     = optional(string, "Open")
    tags                  = optional(map(string), {})
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    scoped_services = optional(map(object({
      name               = string
      linked_resource_id = optional(string)
      log_analytics = optional(object({
        key    = optional(string)
        lz_key = optional(string)
      }))
      application_insights = optional(object({
        key    = optional(string)
        lz_key = optional(string)
      }))
      timeouts = optional(object({
        create = optional(string)
        read   = optional(string)
        delete = optional(string)
      }))
    })), {})
    private_endpoints = optional(any, {})
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = contains(["Open", "PrivateOnly"], var.settings.ingestion_access_mode)
    error_message = "ingestion_access_mode must be Open or PrivateOnly."
  }

  validation {
    condition     = contains(["Open", "PrivateOnly"], var.settings.query_access_mode)
    error_message = "query_access_mode must be Open or PrivateOnly."
  }

  validation {
    condition = alltrue([
      for service in values(var.settings.scoped_services) : (
        service.linked_resource_id != null ||
        try(service.log_analytics.key, null) != null ||
        try(service.application_insights.key, null) != null
      )
    ])
    error_message = "Each scoped service requires linked_resource_id, log_analytics.key, or application_insights.key."
  }
}

variable "remote_objects" {
  description = "Combined resource groups, workspaces, Application Insights components, networks, and private DNS zones."
  type        = any
  default     = {}
}

variable "base_tags" {
  description = "Whether to inherit resource group and global tags."
  type        = bool
  default     = false
}
