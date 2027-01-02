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
  description = "Azure region where the Kubernetes Fleet Manager will be created. Defaults to the resource group location."
  type        = string
  default     = null
}

variable "resource_group" {
  description = "Resource group object where the Kubernetes Fleet Manager will be created."
  type        = any
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group where the Kubernetes Fleet Manager will be created."
  type        = string
  default     = null
}

variable "base_tags" {
  description = "Whether to inherit tags from the resource group."
  type        = bool
  default     = false
}

variable "remote_objects" {
  description = "Remote objects map for cross-resource lookups (aks_clusters)."
  type        = any
  default     = {}
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Azure Kubernetes Fleet Manager and optional Fleet Members. Undeclared attributes are ignored by Terraform.
    Configuration attributes:
      - name - (Required) Name of the Kubernetes Fleet Manager (passed through azurecaf_name).
      - members - (Optional) Map of member AKS clusters (name, kubernetes_cluster_id or aks_cluster_key + lz_key, group).
      - tags - (Optional) Map of tags to assign to the resource.
      - timeouts - (Optional) Custom operation timeouts (create, read, update, delete).
  DESCRIPTION
  type = object({
    name = string
    members = optional(map(object({
      name                  = string
      kubernetes_cluster_id = optional(string)
      aks_cluster_key       = optional(string)
      lz_key                = optional(string)
      group                 = optional(string)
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
