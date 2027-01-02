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
  description = "Azure region where the Data Collection Endpoint will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Data Collection Endpoint will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Data Collection Endpoint will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Monitor Data Collection Endpoint. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Data Collection Endpoint (passed through azurecaf_name).
      - kind - (Optional) Kind of the Data Collection Endpoint. Valid values: Linux, Windows.
      - description - (Optional) Description of the Data Collection Endpoint.
      - public_network_access_enabled - (Optional) Whether network access from public internet to the Data Collection Endpoint is allowed.
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                          = string
    kind                          = optional(string)
    description                   = optional(string)
    public_network_access_enabled = optional(bool)
    tags                          = optional(map(string))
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
    condition     = var.settings.kind == null || contains(["Linux", "Windows"], var.settings.kind)
    error_message = "settings.kind must be either 'Linux' or 'Windows' when specified."
  }
}
