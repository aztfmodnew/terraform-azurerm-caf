# Split from variables.tf - group: integration

variable "subscription_billing_role_assignments" {
  description = "Configuration object - subscription billing roleassignments."
  default     = {}
}

variable "billing" {
  description = "Configuration object - Billing information."
  default     = {}
}

variable "messaging" {
  description = "Configuration object - messaging resources"
  default     = {}
}

variable "event_hubs" {
  description = "Configuration object - Event Hub resources"
  default     = {}
}

variable "bot" {
  description = "Configuration object - Bot Service Resources"
  default     = {}
}

variable "communication" {
  description = "Configuration object - communication resources"
  default     = {}
}

variable "apim" {
  description = <<DESCRIPTION
Configuration object for API Management resources and routing-layer modules.
For each apim.api_management entry, optional internal_gateway_private_dns creates
a private zone named after the actual gateway hostname and an apex (@) A record
for its private IPs. Requires virtual_network_type = "Internal".
- ttl (Optional number): record TTL in seconds; defaults to 300.
- vnet_links (Optional map): business-keyed client VNet links. Each accepts
  virtual_network_id or vnet_key and optional lz_key (current landing zone by
  default). Direct IDs take precedence. Auto-registration is disabled.
Omitting internal_gateway_private_dns creates no zone, record, or links.
Never create an authoritative azure-api.net zone. This covers only the default
gateway hostname, not custom domains,
management, developer portal, or additional regional gateways.
For each apim.api_management_api_policy entry, optional caf_policy_references
opts in to a standard generated policy when xml_content and xml_link are both
absent or null:
- policy_fragment_key (Optional string): key in apim.api_management_policy_fragment;
  includes the selected fragment using its actual module name output.
- backend_pool_key (Optional string): key in apim.api_management_backend_pool;
  selects the backend using its actual module name output.
The envelope has inbound base then the selected fragment/backend, backend
forward-request timeout 120, and outbound/on-error base. At least one selector
must be non-null to generate XML. Keys are local to this configuration;
missing keys fail resolution. Explicit xml_content or xml_link takes precedence
over references and passes through unchanged, without resolving those keys.
This opt-in composition is newly introduced, not an established legacy pattern.
  DESCRIPTION
  default     = {}
}

variable "integration" {
  description = "Configuration object for integration services, including Azure API Center."
  default     = {}
}

variable "iot" {
  description = "Configuration object - IoT"
  default = {
    # digital_twins_instances                 = {}
    # digital_twins_endpoint_eventhubs                 = {}
    # digital_twins_endpoint_eventgrids = {}
    # digital_twins_endpoint_servicebuses = {}

  }
}

variable "resource_provider_registration" {
  default = {}
}
