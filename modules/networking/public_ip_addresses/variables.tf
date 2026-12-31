variable "global_settings" {
  description = "Global settings object (see module README.md)"
  type        = any
}
variable "name" {
  description = "(Required) Specifies the name of the Public IP resource . Changing this forces a new resource to be created."
  type        = string
}
variable "sku" {
  description = "(Optional) The SKU of the Public IP. Accepted values are Basic and Standard. Defaults to Standard."
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Basic", "Standard"], var.sku)
    error_message = "Provide an allowed value as defined in https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip#sku."
  }
}
variable "sku_tier" {
  description = "(Optional) The SKU Tier that should be used for the Public IP. Possible values are Regional and Global. Defaults to Regional."
  type        = string
  default     = "Regional"
  # validation {
  #   condition     = contains(["Regional", "Global"], var.sku_tier)
  #   error_message = "Provide an allowed value as defined in https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip#sku_tier."
  # }
}

variable "allocation_method" {
  description = "(Optional) Defines the allocation method for this IP address. Possible values are Static or Dynamic. Defaults to Static."
  type        = string
  default     = "Static"

  validation {
    condition     = contains(["Dynamic", "Static"], var.allocation_method)
    error_message = "Provide an allowed value as defined in https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip#allocation_method."
  }
}
variable "ip_version" {
  description = "(Optional) The IP Version to use, IPv6 or IPv4."
  type        = string
  default     = "IPv4"

  validation {
    condition     = contains(["IPv4", "IPv6"], var.ip_version)
    error_message = "Provide an allowed value as defined in https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip#ip_version."
  }
}

variable "idle_timeout_in_minutes" {
  description = "(Optional) Specifies the timeout for the TCP idle connection. The value can be set between 4 and 30 minutes."
  type        = number
  default     = null

  validation {
    condition     = var.idle_timeout_in_minutes == null ? true : (var.idle_timeout_in_minutes >= 4 && var.idle_timeout_in_minutes <= 30)
    error_message = "Provide an allowed value (4-30) as defined in https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip#idle_timeout_in_minutes."
  }
}

variable "domain_name_label" {
  description = "(Optional) Label for the Domain Name. Will be used to make up the FQDN. If a domain name label is specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system."
  default     = null
  type        = string
}

variable "domain_name_label_scope" {
  description = "(Optional) Scope for the domain name label (NoReuse, ResourceGroupReuse, SubscriptionReuse, TenantReuse)."
  default     = null
  type        = string
}

variable "ddos_protection_mode" {
  description = "(Optional) The DDoS protection mode of the public IP (Disabled, Enabled, VirtualNetworkInherited)."
  default     = null
  type        = string
}

variable "ddos_protection_plan_id" {
  description = "(Optional) The ID of the DDoS protection plan associated with the public IP."
  default     = null
  type        = string
}

variable "edge_zone" {
  description = "(Optional) Specifies the Edge Zone within the Azure Region where this Public IP should exist."
  default     = null
  type        = string
}

variable "generate_domain_name_label" {
  description = "Generate automatically the domain name label, if set to true, automatically generate a domain name label with the name"
  type        = bool
  default     = false
}

variable "reverse_fqdn" {
  description = "(Optional) A fully qualified domain name that resolves to this public IP address. If the reverseFqdn is specified, then a PTR DNS record is created pointing from the IP address in the in-addr.arpa domain to the reverse FQDN."
  type        = string
  default     = null
}

variable "tags" {
  description = "(Optional) Tags for the resource to be deployed."
  default     = null
  type        = map(any)
}

variable "zones" {
  description = "The availability zone to allocate the Public IP in. Possible values are 1, 2, 3. Defaults to null."
  type        = list(string)
  nullable    = true

  validation {
    condition     = setunion(["1", "2", "3"], var.zones == null ? [""] : var.zones) == toset(["1", "2", "3"])
    error_message = "Update behavior to mandate specifying the zones in order to avoid accidental resources destructions. https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip#zone."
  }
}

variable "diagnostics" {
  description = "(Optional) Diagnostics objects where to deploy the diagnostics profiles."
  default     = {}
}

variable "diagnostic_profiles" {
  description = "(Optional) Diagnostics profile settings to be deployed for the resource."
  default     = {}
}

variable "ip_tags" {
  description = "(Optional) A mapping of IP tags to assign to the public IP."
  default     = {}
  type        = map(any)
}

variable "public_ip_prefix_id" {
  description = "(Optional) If specified then public IP address allocated will be provided from the public IP prefix resource."
  default     = null
  type        = string
}

variable "location" {
  description = "location of the resource if different from the resource group."
  type        = string
  default     = null
}
variable "resource_group_name" {
  description = "Resource group object to deploy the Azure resource"
  type        = string
  default     = null
}
variable "resource_group" {
  description = "Resource group object to deploy the Azure resource"
  type        = any
}
variable "base_tags" {
  description = "Base tags for the resource to be inherited from the resource group."
  type        = bool
}
