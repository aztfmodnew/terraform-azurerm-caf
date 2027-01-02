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
  description = "Remote objects map for cross-resource lookups (monitor_data_collection_rules, monitor_data_collection_endpoints)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Monitor Data Collection Rule Association. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Optional) Name of the association (passed through azurecaf_name). Required for DCR associations; omit for DCE associations.
      - target_resource_id - (Required) Resource ID of the target resource (e.g., VM, VMSS, AKS cluster) to associate.
      - data_collection_rule_id - (Optional) Direct ID of the Data Collection Rule to associate.
      - data_collection_rule_key - (Optional) CAF key of the Data Collection Rule in remote_objects.monitor_data_collection_rules.
      - data_collection_rule_lz_key - (Optional) Landing zone key for cross-LZ DCR lookup.
      - data_collection_endpoint_id - (Optional) Direct ID of the Data Collection Endpoint to associate.
      - data_collection_endpoint_key - (Optional) CAF key of the Data Collection Endpoint in remote_objects.monitor_data_collection_endpoints.
      - data_collection_endpoint_lz_key - (Optional) Landing zone key for cross-LZ DCE lookup.
      - description - (Optional) Description of the association.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name                            = optional(string)
    target_resource_id              = string
    data_collection_rule_id         = optional(string)
    data_collection_rule_key        = optional(string)
    data_collection_rule_lz_key     = optional(string)
    data_collection_endpoint_id     = optional(string)
    data_collection_endpoint_key    = optional(string)
    data_collection_endpoint_lz_key = optional(string)
    description                     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })

  validation {
    condition     = trimspace(var.settings.target_resource_id) != ""
    error_message = "settings.target_resource_id must not be empty."
  }

  validation {
    condition = (
      (var.settings.data_collection_rule_id != null || var.settings.data_collection_rule_key != null) !=
      (var.settings.data_collection_endpoint_id != null || var.settings.data_collection_endpoint_key != null)
    )
    error_message = "Exactly one of data_collection_rule_(id|key) or data_collection_endpoint_(id|key) must be specified."
  }
}
