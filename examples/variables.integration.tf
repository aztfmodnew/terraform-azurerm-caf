# Split from variables.tf - group: integration

variable "event_hub_namespaces" {
  type    = any
  default = {}
}

variable "event_hubs" {
  type    = any
  default = {}
}

variable "automations" {
  type    = any
  default = {}
}

variable "automation_powershell72_module" {
  default = {}
}

variable "automation_schedules" {
  type    = any
  default = {}
}

variable "automation_runbooks" {
  type    = any
  default = {}
}

variable "automation_log_analytics_links" {
  type    = any
  default = {}
}

variable "event_hub_auth_rules" {
  type    = any
  default = {}
}

variable "event_hub_namespace_auth_rules" {
  type    = any
  default = {}
}

variable "event_hub_consumer_groups" {
  type    = any
  default = {}
}

variable "servicebus_namespaces" {
  default = {}
  type    = any
}

variable "servicebus_topics" {
  type    = any
  default = {}
}

variable "servicebus_queues" {
  type    = any
  default = {}
}

variable "azure_bots" {
  type    = any
  default = {}
}

variable "communication_services" {
  type    = any
  default = {}
}

variable "signalr_services" {
  type    = any
  default = {}
}

variable "api_management" {
  description = <<DESCRIPTION
Map of business-keyed APIM service settings. Defaults to an empty map.
Each value follows modules/apim/api_management/variables.tf. The root composition
also supports internal_gateway_private_dns (Optional object), omitted by default:
- ttl (Optional number): DNS TTL in seconds; defaults to 300.
- vnet_links (Optional map): business-keyed links accepting virtual_network_id
  (takes precedence) or vnet_key and optional lz_key (current zone by default).
Requires virtual_network_type = "Internal". Creates a private zone for the actual
generated gateway hostname, an apex (@) A record for its private IPs, and the
requested links with auto-registration disabled. Never create an azure-api.net
apex zone. Omission creates no DNS resources. Custom domains,
management, developer portal, and regional gateway records are not configured.
DESCRIPTION
  type = map(object({
    name                = string
    publisher_name      = string
    publisher_email     = string
    sku_name            = string
    region              = optional(string)
    resource_group_key  = optional(string)
    resource_group_name = optional(string)
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))

    additional_location = optional(object({
      location             = string
      capacity             = optional(number)
      zones                = optional(list(string))
      public_ip_address_id = optional(string)
      gateway_disabled     = optional(bool)
      virtual_network_configuration = optional(object({
        subnet_id  = optional(string)
        lz_key     = optional(string)
        vnet_key   = optional(string)
        subnet_key = optional(string)
      }))
    }))
    additional_locations = optional(map(object({
      location             = string
      capacity             = optional(number)
      zones                = optional(list(string))
      public_ip_address_id = optional(string)
      gateway_disabled     = optional(bool)
      virtual_network_configuration = optional(object({
        subnet_id  = optional(string)
        lz_key     = optional(string)
        vnet_key   = optional(string)
        subnet_key = optional(string)
      }))
    })), {})
    certificate = optional(object({
      encoded_certificate  = string
      store_name           = string
      certificate_password = optional(string)
    }))
    certificates = optional(map(object({
      encoded_certificate  = string
      store_name           = string
      certificate_password = optional(string)
    })), {})
    client_certificate_enabled = optional(bool)
    delegation = optional(object({
      subscriptions_enabled     = optional(bool)
      user_registration_enabled = optional(bool)
      url                       = optional(string)
      validation_key            = optional(string)
    }))
    gateway_disabled     = optional(bool)
    min_api_version      = optional(string)
    zones                = optional(list(string))
    public_ip_address_id = optional(string)
    public_ip_address = optional(object({
      key    = string
      lz_key = optional(string)
    }))
    public_network_access_enabled = optional(bool, true)
    virtual_network_type          = optional(string, "None")
    internal_gateway_private_dns = optional(object({
      ttl = optional(number, 300)
      vnet_links = optional(map(object({
        virtual_network_id = optional(string)
        vnet_key           = optional(string)
        lz_key             = optional(string)
      })), {})
    }))
    virtual_network_configuration = optional(object({
      subnet_id  = optional(string)
      lz_key     = optional(string)
      vnet_key   = optional(string)
      subnet_key = optional(string)
    }))
    identity = optional(object({
      type                  = string
      identity_ids          = optional(list(string))
      managed_identity_keys = optional(list(string), [])
      remote                = optional(map(object({ managed_identity_keys = list(string) })), {})
    }))
    hostname_configuration = optional(object({
      managements = optional(map(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      })), {})
      portals = optional(map(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      })), {})
      developer_portals = optional(map(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      })), {})
      proxies = optional(map(object({
        default_ssl_binding             = optional(bool)
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      })), {})
      scms = optional(map(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      })), {})
      management = optional(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      }))
      portal = optional(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      }))
      developer_portal = optional(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      }))
      proxy = optional(object({
        default_ssl_binding             = optional(bool)
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      }))
      scm = optional(object({
        host_name                       = string
        key_vault_certificate_id        = optional(string)
        key_vault_id                    = optional(string)
        certificate                     = optional(string)
        certificate_password            = optional(string)
        negotiate_client_certificate    = optional(bool)
        ssl_keyvault_identity_client_id = optional(string)
      }))
    }))
    management = optional(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    }))
    portal = optional(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    }))
    developer_portal = optional(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    }))
    proxy = optional(object({
      default_ssl_binding             = optional(bool)
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    }))
    scm = optional(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    }))
    notification_sender_email = optional(string)
    protocols = optional(object({
      http2_enabled = optional(bool)
      enable_http2  = optional(bool)
    }))
    security = optional(object({
      backend_ssl30_enabled                               = optional(bool)
      backend_tls10_enabled                               = optional(bool)
      backend_tls11_enabled                               = optional(bool)
      frontend_ssl30_enabled                              = optional(bool)
      frontend_tls10_enabled                              = optional(bool)
      frontend_tls11_enabled                              = optional(bool)
      tls_ecdhe_ecdsa_with_aes128_cbc_sha_ciphers_enabled = optional(bool)
      tls_ecdhe_ecdsa_with_aes256_cbc_sha_ciphers_enabled = optional(bool)
      tls_ecdhe_rsa_with_aes128_cbc_sha_ciphers_enabled   = optional(bool)
      tls_ecdhe_rsa_with_aes256_cbc_sha_ciphers_enabled   = optional(bool)
      tls_ecdheRsa_with_aes128_cbc_sha_ciphers_enabled    = optional(bool)
      tls_ecdheRsa_with_aes256_cbc_sha_ciphers_enabled    = optional(bool)
      tls_rsa_with_aes128_cbc_sha256_ciphers_enabled      = optional(bool)
      tls_rsa_with_aes128_cbc_sha_ciphers_enabled         = optional(bool)
      tls_rsa_with_aes128_gcm_sha256_ciphers_enabled      = optional(bool)
      tls_rsa_with_aes256_cbc_sha256_ciphers_enabled      = optional(bool)
      tls_rsa_with_aes256_cbc_sha_ciphers_enabled         = optional(bool)
      tls_rsa_with_aes256_gcm_sha384_ciphers_enabled      = optional(bool)
      triple_des_ciphers_enabled                          = optional(bool)
      enable_backend_ssl30                                = optional(bool)
      enable_backend_tls10                                = optional(bool)
      enable_backend_tls11                                = optional(bool)
      enable_frontend_ssl30                               = optional(bool)
      enable_frontend_tls10                               = optional(bool)
      enable_frontend_tls11                               = optional(bool)
      enable_triple_des_ciphers                           = optional(bool)
      disable_backend_ssl30                               = optional(bool)
      disable_backend_tls10                               = optional(bool)
      disable_backend_tls11                               = optional(bool)
      disable_frontend_ssl30                              = optional(bool)
      disable_frontend_tls10                              = optional(bool)
      disable_frontend_tls11                              = optional(bool)
    }))
    sign_in = optional(object({
      enabled = bool
    }))
    sign_up = optional(object({
      enabled = bool
      terms_of_service = optional(object({
        consent_required = bool
        enabled          = bool
        text             = optional(string)
      }))
    }))
    terms_of_service = optional(object({
      consent_required = bool
      enabled          = bool
      text             = optional(string)
    }))
    tenant_access = optional(object({
      enabled = bool
    }))
    tags                = optional(map(string), {})
    private_endpoints   = optional(any, {})
    diagnostic_profiles = optional(map(any), {})
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}

}

variable "api_management_api" {
  description = "Map of business-keyed settings for API definitions, including revisions, protocols, backend URLs, imports and versioning. Each value follows modules/apim/api_management_api/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                = string
    revision            = string
    resource_group_key  = optional(string)
    resource_group_name = optional(string)
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_type     = optional(string, "http")
    display_name = optional(string)
    path         = optional(string)
    protocols    = optional(list(string))
    description  = optional(string)
    contact = optional(object({
      email = optional(string)
      name  = optional(string)
      url   = optional(string)
    }))
    import = optional(object({
      content_format = string
      content_value  = string
      wsdl_selector = optional(object({
        service_name  = string
        endpoint_name = string
      }))
    }))
    license = optional(object({
      name = optional(string)
      url  = optional(string)
    }))
    oauth2_authorization = optional(object({
      authorization_server_name = string
      scope                     = optional(string)
    }))
    openid_authentication = optional(object({
      openid_provider_name         = string
      bearer_token_sending_methods = optional(list(string))
    }))
    service_url = optional(string)
    subscription_key_parameter_names = optional(object({
      header = string
      query  = string
    }))
    subscription_required = optional(bool, true)
    terms_of_service_url  = optional(string)
    version               = optional(string)
    version_set_id        = optional(string)
    revision_description  = optional(string)
    version_description   = optional(string)
    source_api_id         = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}

}

variable "api_management_api_diagnostic" {
  description = "Map of business-keyed settings for API-specific gateway telemetry, including logger selection, sampling and request/response logging. Each value follows modules/apim/api_management_api_diagnostic/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    identifier          = string
    resource_group_key  = optional(string)
    resource_group_name = optional(string)
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_management_logger = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      id     = optional(string)
    }))
    always_log_errors         = optional(bool)
    http_correlation_protocol = optional(string)
    log_client_ip             = optional(bool)
    sampling_percentage       = optional(number)
    verbosity                 = optional(string)
    operation_name_format     = optional(string, "Name")
    backend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(set(string))
      data_masking = optional(object({
        query_params = optional(list(object({
          mode  = string
          value = string
        })), [])
        headers = optional(list(object({
          mode  = string
          value = string
        })), [])
      }))
    }))
    backend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(set(string))
      data_masking = optional(object({
        query_params = optional(list(object({
          mode  = string
          value = string
        })), [])
        headers = optional(list(object({
          mode  = string
          value = string
        })), [])
      }))
    }))
    frontend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(set(string))
      data_masking = optional(object({
        query_params = optional(list(object({
          mode  = string
          value = string
        })), [])
        headers = optional(list(object({
          mode  = string
          value = string
        })), [])
      }))
    }))
    frontend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(set(string))
      data_masking = optional(object({
        query_params = optional(list(object({
          mode  = string
          value = string
        })), [])
        headers = optional(list(object({
          mode  = string
          value = string
        })), [])
      }))
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}

}

variable "api_management_logger" {
  description = "Map of business-keyed settings for Telemetry destinations registered with APIM, such as Application Insights or Event Hubs, for use by diagnostic configurations. Each value follows modules/apim/api_management_logger/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name        = string
    buffered    = optional(bool)
    description = optional(string)
    resource_id = optional(string)
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group_key = optional(string)
    resource = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    application_insights = optional(object({
      key                 = optional(string)
      lz_key              = optional(string)
      name                = optional(string)
      instrumentation_key = optional(string)
      connection_string   = optional(string)
      identity_client_id  = optional(string)
    }))
    eventhub = optional(object({
      name                             = optional(string)
      event_hub_name                   = optional(string)
      event_hub_namespace_name         = optional(string)
      connection_string                = optional(string)
      endpoint_uri                     = optional(string)
      resource_id                      = optional(string)
      user_assigned_identity_client_id = optional(string)
      event_hub_namespace_key          = optional(string)
      event_hub_key                    = optional(string)
      authorization_rule_key           = optional(string)
      managed_identity_key             = optional(string)
      event_hub_namespace = optional(object({
        id           = optional(string)
        key          = optional(string)
        lz_key       = optional(string)
        name         = optional(string)
        endpoint_uri = optional(string)
      }))
      namespace = optional(object({
        id           = optional(string)
        key          = optional(string)
        lz_key       = optional(string)
        name         = optional(string)
        endpoint_uri = optional(string)
      }))
      event_hub = optional(object({
        id     = optional(string)
        key    = optional(string)
        lz_key = optional(string)
        name   = optional(string)
      }))
      hub = optional(object({
        id     = optional(string)
        key    = optional(string)
        lz_key = optional(string)
        name   = optional(string)
      }))
      authorization_rule = optional(object({
        key                       = optional(string)
        lz_key                    = optional(string)
        primary_connection_string = optional(string)
      }))
      event_hub_authorization_rule = optional(object({
        key                       = optional(string)
        lz_key                    = optional(string)
        primary_connection_string = optional(string)
      }))
      event_hub_namespace_authorization_rule = optional(object({
        key                       = optional(string)
        lz_key                    = optional(string)
        primary_connection_string = optional(string)
      }))
      managed_identity = optional(object({
        client_id = optional(string)
        key       = optional(string)
        lz_key    = optional(string)
      }))
      identity = optional(object({
        client_id = optional(string)
        key       = optional(string)
        lz_key    = optional(string)
      }))
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_operation" {
  description = "Map of business-keyed settings for HTTP operations within APIs, including methods, URL templates, parameters and request/response contracts. Each value follows modules/apim/api_management_api_operation/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    operation_id        = string
    display_name        = string
    method              = string
    url_template        = string
    description         = optional(string)
    api_management_name = optional(string)
    api_name            = optional(string)
    resource_group_name = optional(string)
    resource_group_key  = optional(string)
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    request = optional(object({
      description = optional(string)
      headers = optional(map(object({
        name          = string
        required      = bool
        type          = string
        description   = optional(string)
        default_value = optional(string)
        values        = optional(set(string))
        schema_id     = optional(string)
        type_name     = optional(string)
        examples = optional(map(object({
          name           = string
          summary        = optional(string)
          description    = optional(string)
          value          = optional(string)
          external_value = optional(string)
        })), {})
      })), {})
      query_parameters = optional(map(object({
        name          = string
        required      = bool
        type          = string
        description   = optional(string)
        default_value = optional(string)
        values        = optional(set(string))
        schema_id     = optional(string)
        type_name     = optional(string)
        examples = optional(map(object({
          name           = string
          summary        = optional(string)
          description    = optional(string)
          value          = optional(string)
          external_value = optional(string)
        })), {})
      })), {})
      representations = optional(map(object({
        content_type = string
        form_parameters = optional(map(object({
          name          = string
          required      = bool
          type          = string
          description   = optional(string)
          default_value = optional(string)
          values        = optional(set(string))
          schema_id     = optional(string)
          type_name     = optional(string)
          examples = optional(map(object({
            name           = string
            summary        = optional(string)
            description    = optional(string)
            value          = optional(string)
            external_value = optional(string)
          })), {})
        })), {})
        examples = optional(map(object({
          name           = string
          summary        = optional(string)
          description    = optional(string)
          value          = optional(string)
          external_value = optional(string)
        })), {})
        schema_id = optional(string)
        type_name = optional(string)
      })), {})
    }))
    responses = optional(map(object({
      status_code = number
      description = optional(string)
      headers = optional(map(object({
        name          = string
        required      = bool
        type          = string
        description   = optional(string)
        default_value = optional(string)
        values        = optional(set(string))
        schema_id     = optional(string)
        type_name     = optional(string)
        examples = optional(map(object({
          name           = string
          summary        = optional(string)
          description    = optional(string)
          value          = optional(string)
          external_value = optional(string)
        })), {})
      })), {})
      representations = optional(map(object({
        content_type = string
        form_parameters = optional(map(object({
          name          = string
          required      = bool
          type          = string
          description   = optional(string)
          default_value = optional(string)
          values        = optional(set(string))
          schema_id     = optional(string)
          type_name     = optional(string)
          examples = optional(map(object({
            name           = string
            summary        = optional(string)
            description    = optional(string)
            value          = optional(string)
            external_value = optional(string)
          })), {})
        })), {})
        examples = optional(map(object({
          name           = string
          summary        = optional(string)
          description    = optional(string)
          value          = optional(string)
          external_value = optional(string)
        })), {})
        schema_id = optional(string)
        type_name = optional(string)
      })), {})
    })), {})
    template_parameters = optional(map(object({
      name          = string
      required      = bool
      type          = string
      description   = optional(string)
      default_value = optional(string)
      values        = optional(set(string))
      schema_id     = optional(string)
      type_name     = optional(string)
      examples = optional(map(object({
        name           = string
        summary        = optional(string)
        description    = optional(string)
        value          = optional(string)
        external_value = optional(string)
      })), {})
    })), {})
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_backend" {
  description = <<DESCRIPTION
  The api_management_backend object is a map keyed by business key. Each value registers an upstream backend that APIM policies can route requests to.
  These are the settings that can be configured:
  - name - (Required) Backend resource name processed by CAF naming.
  - protocol - (Required) Backend protocol; must be "http" or "soap".
  - url - (Required) Backend host or base URL.
  - api_management - (Optional) APIM parent reference.
    - id - (Optional) APIM resource ID retained as reference metadata.
    - name - (Optional) Direct APIM service name.
    - key - (Optional) Business key in the combined APIM objects.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - resource_group - (Optional) Resource-group parent reference.
    - id - (Optional) Resource-group resource ID retained as reference metadata.
    - name - (Optional) Direct resource-group name.
    - key - (Optional) Business key in the combined resource-group objects.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - resource_group_name - (Optional) Direct APIM resource-group name.
  - title - (Optional) Short backend label.
  - description - (Optional) Backend documentation.
  - resource_id - (Optional) Management URI or ARM ID for the backing service.
  - credentials - (Optional) Credentials and parameters sent to the upstream.
    - authorization - (Optional) Authorization settings.
      - parameter - (Optional) Authorization parameter.
      - scheme - (Optional) Authorization scheme.
    - certificate - (Optional) List of client-certificate thumbprints already present in APIM.
    - header - (Optional) Map of request-header names to values.
    - query - (Optional) Map of query-parameter names to values.
  - circuit_breaker_rule - (Optional) Circuit-breaker behavior for backend failures.
    - name - (Required) Rule name.
    - trip_duration - (Required) ISO 8601 duration for which the circuit remains open.
    - accept_retry_after_enabled - (Optional) Honor Retry-After responses.
    - failure_condition - (Required) Failure trigger.
      - interval_duration - (Required) ISO 8601 failure-counting window.
      - count - (Optional) Absolute failure threshold; set exactly one of count or percentage.
      - percentage - (Optional) Failure percentage threshold; set exactly one of count or percentage.
      - error_reasons - (Optional) Failure categories to count.
      - status_code_range - (Optional) HTTP ranges; defaults to an empty list.
        - min - (Required) Minimum status code.
        - max - (Required) Maximum status code.
  - proxy - (Optional) Outbound HTTP proxy.
    - url - (Required) Proxy URL.
    - username - (Optional) Proxy user name.
    - password - (Optional) Proxy password.
  - tls - (Optional) Upstream TLS verification; omitted flags retain provider behavior.
    - validate_certificate_chain - (Optional) Validate the certificate chain.
    - validate_certificate_name - (Optional) Validate the certificate server name.
  - service_fabric_cluster - (Optional) Service Fabric discovery and certificate settings.
    - management_endpoints - (Required) Set of cluster management URLs.
    - max_partition_resolution_retries - (Required) Maximum partition-resolution retries.
    - client_certificate_thumbprint - (Optional) Client-certificate thumbprint.
    - client_certificate_id - (Optional) Client-certificate resource ID.
    - server_certificate_thumbprints - (Optional) Set of trusted server-certificate thumbprints.
    - server_x509_name - (Optional) Set of trusted server names.
      - name - (Required) Certificate common name.
      - issuer_certificate_thumbprint - (Required) Issuer certificate thumbprint.
  - server_x509_name - (Optional) Legacy single trusted server-name object.
    - name - (Required) Certificate common name.
    - issuer_certificate_thumbprint - (Required) Issuer certificate thumbprint.
  - timeouts - (Optional) Provider operation durations; omitted fields retain provider defaults.
    - create - (Optional) Create timeout.
    - read - (Optional) Read timeout.
    - update - (Optional) Update timeout.
    - delete - (Optional) Delete timeout.
DESCRIPTION
  type = map(object({
    name                = string
    protocol            = string
    url                 = string
    resource_group_name = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    circuit_breaker_rule = optional(object({
      name                       = string
      trip_duration              = string
      accept_retry_after_enabled = optional(bool)
      failure_condition = object({
        interval_duration = string
        count             = optional(number)
        percentage        = optional(number)
        error_reasons     = optional(list(string))
        status_code_range = optional(list(object({
          min = number
          max = number
        })), [])
      })
    }))
    credentials = optional(object({
      authorization = optional(object({
        parameter = optional(string)
        scheme    = optional(string)
      }))
      certificate = optional(list(string))
      header      = optional(map(string))
      query       = optional(map(string))
    }))
    description = optional(string)
    proxy = optional(object({
      url      = string
      username = optional(string)
      password = optional(string)
    }))
    resource_id = optional(string)
    server_x509_name = optional(object({
      issuer_certificate_thumbprint = string
      name                          = string
    }))
    service_fabric_cluster = optional(object({
      client_certificate_thumbprint    = optional(string)
      client_certificate_id            = optional(string)
      management_endpoints             = set(string)
      max_partition_resolution_retries = number
      server_certificate_thumbprints   = optional(set(string))
      server_x509_name = optional(set(object({
        issuer_certificate_thumbprint = string
        name                          = string
      })))
    }))
    title = optional(string)
    tls = optional(object({
      validate_certificate_chain = optional(bool)
      validate_certificate_name  = optional(bool)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_ai_backend" {
  description = <<DESCRIPTION
  The api_management_ai_backend object is a map keyed by business key. Each value registers an APIM single backend for an AI HTTPS endpoint and generates its managed-identity authentication policy.
  These are the settings that can be configured:
  - name - (Required) Backend resource name processed by CAF naming.
  - endpoint - (Optional) Direct HTTPS endpoint; exactly one top-level endpoint source is required.
  - url - (Optional) Alias for a direct HTTPS endpoint; exactly one top-level endpoint source is required.
  - ai_services - (Optional) AI Services endpoint reference; exactly one top-level endpoint source is required.
    - endpoint - (Optional) Direct HTTPS endpoint; mutually exclusive with key.
    - key - (Optional) AI Services business key; mutually exclusive with endpoint.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - cognitive_services_account - (Optional) Cognitive Services account endpoint reference.
    - endpoint - (Optional) Direct HTTPS endpoint; mutually exclusive with key.
    - key - (Optional) Cognitive Services account business key; mutually exclusive with endpoint.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - cognitive_account_deployment - (Optional) Cognitive account deployment endpoint reference.
    - endpoint - (Optional) Direct HTTPS endpoint; mutually exclusive with key.
    - key - (Optional) Cognitive deployment business key; mutually exclusive with endpoint.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - cognitive_deployment - (Optional) Cognitive deployment endpoint reference.
    - endpoint - (Optional) Direct HTTPS endpoint; mutually exclusive with key.
    - key - (Optional) Cognitive deployment business key; mutually exclusive with endpoint.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - cognitive_account_project - (Optional) Cognitive account project endpoint reference.
    - endpoint - (Optional) Direct HTTPS endpoint; mutually exclusive with key.
    - key - (Optional) Cognitive project business key; mutually exclusive with endpoint.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
    - endpoint_key - (Optional) Named project endpoint; falls back to endpoint_key at the top level, then "project", then the first endpoint.
  - endpoint_path - (Optional) Path appended to the resolved endpoint; defaults to no path.
  - endpoint_key - (Optional) Default project endpoint selector.
  - api_version - (Optional) APIM backends API version. Defaults to "2024-05-01".
  - protocol - (Optional) Backend protocol. Defaults to "http".
  - title - (Optional) Backend title.
  - description - (Optional) Backend description.
  - resource_id - (Optional) ARM resource ID represented by the backend.
  - azure_region - (Optional) Preferred Azure region; supported only by the 2025 preview API versions listed by the module.
  - api_management_id - (Optional) Direct APIM resource ID.
  - api_management - (Optional) APIM reference.
    - id - (Optional) Direct APIM resource ID.
    - name - (Optional) Direct APIM name.
    - resource_group_name - (Optional) Direct APIM resource-group name used with name.
    - key - (Optional) APIM business key.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - resource_group_name - (Optional) Direct APIM resource-group name.
  - resource_group - (Optional) Resource-group reference.
    - name - (Optional) Direct resource-group name.
    - key - (Optional) Resource-group business key.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - managed_identity - (Optional) Identity selector. Omit to use APIM's system-assigned identity.
    - client_id - (Optional) Direct managed-identity client ID.
    - id - (Optional) Managed-identity resource ID.
    - name - (Optional) Managed-identity name.
    - key - (Optional) Managed-identity business key.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - tls - (Optional) Upstream TLS verification settings.
    - validate_certificate_chain - (Optional) Validate the certificate chain.
    - validate_certificate_name - (Optional) Validate the certificate server name.
  - reconnect - (Optional) AzAPI reconnect action settings.
    - enabled - (Optional) Run the reconnect action. Defaults to true.
    - after - (Optional) Reconnect delay. Defaults to "PT2M".
  - action_timeouts - (Optional) Reconnect action timeouts; omitted fields retain provider defaults.
    - create - (Optional) Create timeout.
    - read - (Optional) Read timeout.
    - update - (Optional) Update timeout.
    - delete - (Optional) Delete timeout.
  - timeouts - (Optional) Backend resource timeouts; omitted fields retain provider defaults.
    - create - (Optional) Create timeout.
    - read - (Optional) Read timeout.
    - update - (Optional) Update timeout.
    - delete - (Optional) Delete timeout.
DESCRIPTION
  type = map(object({
    name              = string
    url               = optional(string)
    endpoint          = optional(string)
    endpoint_path     = optional(string)
    endpoint_key      = optional(string)
    api_version       = optional(string, "2024-05-01")
    protocol          = optional(string, "http")
    title             = optional(string)
    description       = optional(string)
    resource_id       = optional(string)
    azure_region      = optional(string)
    api_management_id = optional(string)
    api_management = optional(object({
      id                  = optional(string)
      key                 = optional(string)
      lz_key              = optional(string)
      name                = optional(string)
      resource_group_name = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    ai_services = optional(object({
      key      = optional(string)
      lz_key   = optional(string)
      endpoint = optional(string)
    }))
    cognitive_services_account = optional(object({
      key      = optional(string)
      lz_key   = optional(string)
      endpoint = optional(string)
    }))
    cognitive_account_deployment = optional(object({
      key      = optional(string)
      lz_key   = optional(string)
      endpoint = optional(string)
    }))
    cognitive_deployment = optional(object({
      key      = optional(string)
      lz_key   = optional(string)
      endpoint = optional(string)
    }))
    cognitive_account_project = optional(object({
      key          = optional(string)
      lz_key       = optional(string)
      endpoint     = optional(string)
      endpoint_key = optional(string)
    }))
    managed_identity = optional(object({
      client_id = optional(string)
      id        = optional(string)
      key       = optional(string)
      lz_key    = optional(string)
      name      = optional(string)
    }))
    tls = optional(object({
      validate_certificate_chain = optional(bool)
      validate_certificate_name  = optional(bool)
    }))
    reconnect = optional(object({
      enabled = optional(bool, true)
      after   = optional(string, "PT2M")
    }))
    action_timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_center" {
  description = "Map of composed Azure API Center services and catalog hierarchies. Each value is passed to modules/integration/api_center."
  type        = map(any)
  default     = {}
}

variable "api_management_backend_pool" {
  description = <<DESCRIPTION
  The api_management_backend_pool object is a map keyed by business key. Each value registers an APIM pool composed from AI or standard child backends.
  These are the settings that can be configured:
  - name - (Required) Pool resource name processed by CAF naming.
  - services - (Required) List of 1 to 30 pool members.
    - id - (Optional) Direct child-backend ARM ID; exactly one of id, key, or name is required.
    - key - (Optional) Child-backend business key; exactly one of id, key, or name is required.
    - name - (Optional) Child-backend name used to derive its ARM ID; exactly one of id, key, or name is required.
    - source - (Optional) Lookup collection, "ai_backends" or "backends". Defaults to "ai_backends".
    - lz_key - (Optional) Landing-zone key for key lookup; defaults to the current landing zone.
    - weight - (Optional) Routing weight from 0 to 100. Defaults to 100.
    - priority - (Optional) Routing priority from 0 to 100. Defaults to 1.
    - preferred_carbon_emission - (Optional) Carbon preference: "VeryLow", "Low", "Medium", "High", or "VeryHigh"; supported by 2025 preview APIs.
  - api_version - (Optional) APIM backends API version. Defaults to "2024-05-01".
  - title - (Optional) Pool title.
  - description - (Optional) Pool description.
  - api_management_id - (Optional) Direct APIM resource ID.
  - api_management - (Optional) APIM reference.
    - id - (Optional) Direct APIM resource ID.
    - name - (Optional) Direct APIM name.
    - resource_group_name - (Optional) Direct APIM resource-group name used with name.
    - key - (Optional) APIM business key.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - resource_group_name - (Optional) Direct APIM resource-group name.
  - resource_group - (Optional) Resource-group reference.
    - name - (Optional) Direct resource-group name.
    - key - (Optional) Resource-group business key.
    - lz_key - (Optional) Landing-zone key; defaults to the current landing zone.
  - session_affinity - (Optional) Cookie-based session affinity; requires "2024-10-01-preview" or later.
    - cookie_name - (Required) Session cookie name.
  - failure_response_status_code - (Optional) Fallback HTTP status from 100 to 599; requires "2024-10-01-preview" or later.
  - reconnect - (Optional) AzAPI reconnect action settings.
    - enabled - (Optional) Run the reconnect action. Defaults to false.
    - after - (Optional) Reconnect delay. Defaults to "PT2M".
  - action_timeouts - (Optional) Reconnect action timeouts; omitted fields retain provider defaults.
    - create - (Optional) Create timeout.
    - read - (Optional) Read timeout.
    - update - (Optional) Update timeout.
    - delete - (Optional) Delete timeout.
  - timeouts - (Optional) Pool resource timeouts; omitted fields retain provider defaults.
    - create - (Optional) Create timeout.
    - read - (Optional) Read timeout.
    - update - (Optional) Update timeout.
    - delete - (Optional) Delete timeout.
DESCRIPTION
  type = map(object({
    name                = string
    api_version         = optional(string, "2024-05-01")
    title               = optional(string)
    description         = optional(string)
    api_management_id   = optional(string)
    resource_group_name = optional(string)
    api_management = optional(object({
      id                  = optional(string)
      key                 = optional(string)
      lz_key              = optional(string)
      name                = optional(string)
      resource_group_name = optional(string)
    }))
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    services = list(object({
      id                        = optional(string)
      name                      = optional(string)
      key                       = optional(string)
      lz_key                    = optional(string)
      source                    = optional(string, "ai_backends")
      weight                    = optional(number, 100)
      priority                  = optional(number, 1)
      preferred_carbon_emission = optional(string)
    }))
    session_affinity = optional(object({
      cookie_name = string
    }))
    failure_response_status_code = optional(number)
    reconnect = optional(object({
      enabled = optional(bool, false)
      after   = optional(string, "PT2M")
    }))
    action_timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_policy" {
  description = <<DESCRIPTION
  Map of business-keyed API-scope policies. Defaults to an empty map.
  Each policy supports:
  - api - (Optional object) API reference. name is a direct name; key and
    optional lz_key select a CAF API. id is retained as reference metadata.
  - api_management - (Optional object) Service reference. name is a direct
    name; key and optional lz_key select a CAF service. id is metadata.
  - resource_group - (Optional object) Resource group reference. name is a
    direct name; key and optional lz_key select a CAF group. id is metadata.
    For these references, direct names take precedence and lz_key defaults to
    the current landing zone.
  - xml_content - (Optional string) Inline policy XML. Supply this, xml_link,
    or opt in to the standard generated policy.
  - xml_link - (Optional string) Public URL of the policy XML.
  - caf_policy_references - (Optional object) Newly introduced opt-in standard
    generated policy, not an established legacy pattern. Used only when both
    xml_content and xml_link are absent or null:
    - policy_fragment_key - (Optional string) Key in api_management_policy_fragment.
      Includes the fragment using its actual module name output.
    - backend_pool_key - (Optional string) Key in api_management_backend_pool.
      Selects the backend using its actual module name output.
    The envelope has inbound base then the selected fragment/backend, backend
    forward-request timeout 120, and outbound/on-error base. At least one selector
    must be non-null. Keys are local; missing keys fail resolution.
    Explicit xml_content or xml_link takes precedence over references and passes
    through unchanged, without resolving those keys.
  - timeouts - (Optional object) create, read, update, and delete duration
    strings; omitted values use provider defaults.
DESCRIPTION
  type = map(object({
    api = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    xml_content = optional(string)
    xml_link    = optional(string)
    caf_policy_references = optional(object({
      policy_fragment_key = optional(string)
      backend_pool_key    = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_operation_policy" {
  description = "Map of business-keyed settings for XML policies attached to individual API operations rather than an entire API. Each value follows modules/apim/api_management_api_operation_policy/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_operation = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    api = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    xml_content = optional(string)
    xml_link    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_operation_tag" {
  description = "Map of business-keyed settings for Associations that label individual API operations with APIM tags. Each value follows modules/apim/api_management_api_operation_tag/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name         = string
    display_name = string
    api_operation = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_user" {
  description = "Map of business-keyed settings for Developer portal user accounts, including profile details, account state and credentials. Each value follows modules/apim/api_management_user/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    user_id      = string
    email        = string
    first_name   = string
    last_name    = string
    confirmation = optional(string)
    note         = optional(string)
    password     = optional(string)
    state        = optional(string)
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group_key  = optional(string)
    resource_group_name = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_custom_domain" {
  description = "Map of business-keyed settings for Custom hostnames and certificates for APIM service endpoints. Each value follows modules/apim/api_management_custom_domain/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      id     = optional(string)
    }))

    developer_portal = optional(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    }))
    developer_portals = optional(map(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    })), {})

    management = optional(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    }))
    managements = optional(map(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    })), {})

    portal = optional(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    }))
    portals = optional(map(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    })), {})

    gateway = optional(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      certificate_request_key         = optional(string)
      lz_key                          = optional(string)
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
      default_ssl_binding             = optional(bool)
    }))
    gateways = optional(any)
    proxy    = optional(any)

    scm = optional(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      certificate_request_key         = optional(string)
      lz_key                          = optional(string)
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    }))
    scms = optional(map(object({
      host_name                       = string
      certificate                     = optional(string)
      certificate_password            = optional(string)
      key_vault_certificate_id        = optional(string)
      key_vault_id                    = optional(string)
      key_vault_certificate           = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      keyvault                        = optional(object({ certificate_key = optional(string), certificate_request_key = optional(string), lz_key = optional(string) }))
      certificate_request_key         = optional(string)
      lz_key                          = optional(string)
      managed_identity                = optional(object({ key = optional(string), lz_key = optional(string), client_id = optional(string) }))
      ssl_keyvault_identity_client_id = optional(string)
      negotiate_client_certificate    = optional(bool)
    })), {})

    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_diagnostic" {
  description = "Map of business-keyed settings for Service-wide APIM gateway telemetry, including logger selection, sampling and request/response logging; these are distinct from Azure Monitor diagnostic settings. Each value follows modules/apim/api_management_diagnostic/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    identifier                = string
    always_log_errors         = optional(bool)
    http_correlation_protocol = optional(string)
    log_client_ip             = optional(bool)
    sampling_percentage       = optional(number)
    verbosity                 = optional(string)
    operation_name_format     = optional(string)
    api_management            = optional(object({ id = optional(string), name = optional(string), key = optional(string), lz_key = optional(string) }))
    resource_group            = optional(object({ id = optional(string), name = optional(string), key = optional(string), lz_key = optional(string) }))
    resource_group_key        = optional(string)
    api_management_logger     = optional(object({ id = optional(string), name = optional(string), key = optional(string), lz_key = optional(string) }))
    backend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
      data_masking = optional(object({
        query_params = optional(list(object({ mode = string, value = string })), [])
        headers      = optional(list(object({ mode = string, value = string })), [])
      }))
    }))
    backend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
      data_masking = optional(object({
        query_params = optional(list(object({ mode = string, value = string })), [])
        headers      = optional(list(object({ mode = string, value = string })), [])
      }))
    }))
    frontend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
      data_masking = optional(object({
        query_params = optional(list(object({ mode = string, value = string })), [])
        headers      = optional(list(object({ mode = string, value = string })), [])
      }))
    }))
    frontend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
      data_masking = optional(object({
        query_params = optional(list(object({ mode = string, value = string })), [])
        headers      = optional(list(object({ mode = string, value = string })), [])
      }))
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_certificate" {
  description = "Map of business-keyed settings for Certificates registered with an APIM service from supplied certificate data or Key Vault references. Each value follows modules/apim/api_management_certificate/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name = string
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    data     = optional(string)
    password = optional(string)
    key_vault_secret = optional(object({
      certificate_key         = optional(string)
      certificate_request_key = optional(string)
      lz_key                  = optional(string)
    }))
    key_vault_secret_id = optional(string)
    key_vault_id        = optional(string)
    key_vault_identity_client = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    key_vault_identity_client_id = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_gateway" {
  description = "Map of business-keyed settings for Self-hosted gateway registrations in APIM; deploying the gateway software is a separate operation. Each value follows modules/apim/api_management_gateway/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name = string
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    description = optional(string)
    location_data = object({
      name     = string
      city     = optional(string)
      district = optional(string)
      region   = optional(string)
    })
    resource_group = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group_key = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_gateway_api" {
  description = "Map of business-keyed settings for Associations that make existing APIs available through registered self-hosted gateways. Each value follows modules/apim/api_management_gateway_api/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_management_gateway = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    api_management_api = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_group" {
  description = "Map of business-keyed settings for Developer portal groups used to organize users and control access to APIM products. Each value follows modules/apim/api_management_group/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name         = string
    display_name = string
    description  = optional(string)
    external_id  = optional(string)
    type         = optional(string)
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
      id     = optional(string)
    }))
    resource_group_key = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_subscription" {
  description = "Map of business-keyed settings for APIM access subscriptions, including ownership, API/product scope, access keys and lifecycle state. Each value follows modules/apim/api_management_subscription/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    display_name    = string
    api_id          = optional(string)
    user_id         = optional(string)
    primary_key     = optional(string)
    secondary_key   = optional(string)
    subscription_id = optional(string)
    state           = optional(string, "submitted")
    allow_tracing   = optional(bool, true)
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group_key  = optional(string)
    resource_group_name = optional(string)
    product = optional(object({
      key        = optional(string)
      lz_key     = optional(string)
      product_id = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_product" {
  description = "Map of business-keyed settings for API product bundles, including publication status, subscription requirements and approval settings. Each value follows modules/apim/api_management_product/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    product_id            = string
    display_name          = string
    published             = bool
    subscription_required = optional(bool, true)
    approval_required     = optional(bool)
    subscriptions_limit   = optional(number)
    description           = optional(string)
    terms                 = optional(string)
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    resource_group_key  = optional(string)
    resource_group_name = optional(string)
    policy = optional(object({
      xml_file    = optional(string)
      xml_content = optional(string)
      xml_link    = optional(string)
      timeouts = optional(object({
        create = optional(string)
        read   = optional(string)
        update = optional(string)
        delete = optional(string)
      }))
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_named_value" {
  description = "Map of business-keyed settings for Reusable policy values, including literal text, secrets and values retrieved through Key Vault references. Each value follows modules/apim/api_management_named_value/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                = string
    display_name        = string
    value               = optional(string)
    secret              = optional(bool, false)
    tags                = optional(list(string))
    resource_group_name = optional(string)
    resource_group = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    api_management = optional(object({
      key    = optional(string)
      lz_key = optional(string)
      name   = optional(string)
    }))
    value_from_key_vault = optional(object({
      secret_id   = optional(string)
      secret_name = optional(string)
      key_vault = optional(object({
        key    = string
        lz_key = optional(string)
      }))
      identity_client_id = optional(string)
      managed_identity = optional(object({
        key    = string
        lz_key = optional(string)
      }))
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_release" {
  description = "Map of business-keyed settings for Releases that publish a selected API revision, with optional release notes. Each value follows modules/apim/api_management_api_release/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name   = string
    api_id = optional(string)
    api = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    notes = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_schema" {
  description = "Map of business-keyed settings for API request/response schemas, supplied as schema content or supported structured definitions/components. Each value follows modules/apim/api_management_api_schema/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    schema_id           = string
    content_type        = string
    value               = optional(string)
    components          = optional(string)
    definitions         = optional(string)
    api_name            = optional(string)
    api_management_name = optional(string)
    resource_group_name = optional(string)
    api = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    api_management = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_tag" {
  description = "Map of business-keyed settings for Associations that label existing APIs with APIM tags. Each value follows modules/apim/api_management_api_tag/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_id = optional(string)
    name   = optional(string)
    api = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    tag = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_tag_description" {
  description = "Map of business-keyed settings for API-specific tag descriptions and external documentation metadata. Each value follows modules/apim/api_management_api_tag_description/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_tag_id = optional(string)
    api_tag = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    description                        = optional(string)
    external_documentation_url         = optional(string)
    external_documentation_description = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_api_version_set" {
  description = "Map of business-keyed settings for Groups of related API versions, including how the version is selected through a path, header or query parameter. Each value follows modules/apim/api_management_api_version_set/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                = string
    display_name        = string
    versioning_scheme   = string
    description         = optional(string)
    version_header_name = optional(string)
    version_query_name  = optional(string)
    api_management_name = optional(string)
    resource_group_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_gateway_certificate_authority" {
  description = "Map of business-keyed settings for Certificate authority trust configuration for certificates used by self-hosted APIM gateways. Each value follows modules/apim/api_management_gateway_certificate_authority/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_management_id = optional(string)
    certificate_name  = optional(string)
    gateway_name      = optional(string)
    is_trusted        = optional(bool)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    certificate = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    gateway = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_gateway_host_name_configuration" {
  description = "Map of business-keyed settings for Self-hosted gateway hostname bindings, including certificates, client certificate negotiation and TLS/HTTP settings. Each value follows modules/apim/api_management_gateway_host_name_configuration/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                               = string
    host_name                          = string
    api_management_id                  = optional(string)
    gateway_name                       = optional(string)
    certificate_id                     = optional(string)
    request_client_certificate_enabled = optional(bool)
    http2_enabled                      = optional(bool, true)
    tls10_enabled                      = optional(bool)
    tls11_enabled                      = optional(bool)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    gateway = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    certificate = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_global_schema" {
  description = "Map of business-keyed settings for Reusable service-level schema definitions, including their content type, schema content and documentation. Each value follows modules/apim/api_management_global_schema/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    schema_id           = string
    type                = string
    value               = string
    description         = optional(string)
    api_management_name = optional(string)
    resource_group_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_group_user" {
  description = "Map of business-keyed settings for Membership associations between existing APIM developer portal users and groups. Each value follows modules/apim/api_management_group_user/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    user_id             = optional(string)
    group_name          = optional(string)
    api_management_name = optional(string)
    resource_group_name = optional(string)
    user = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    api_management = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_policy" {
  description = "Map of business-keyed settings for Service-scope XML policies applied across an APIM instance. Each value follows modules/apim/api_management_policy/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_management_id = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    xml_content = optional(string)
    xml_link    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_policy_fragment" {
  description = "Map of business-keyed settings for Reusable service-scope XML policy fragments that other APIM policies can include. Each value follows modules/apim/api_management_policy_fragment/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name              = string
    value             = string
    format            = optional(string, "xml")
    description       = optional(string)
    api_management_id = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_product_api" {
  description = "Map of business-keyed settings for Associations that include existing APIs in existing APIM products. Each value follows modules/apim/api_management_product_api/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_name            = optional(string)
    product_id          = optional(string)
    api_management_name = optional(string)
    resource_group_name = optional(string)
    api = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    product = optional(object({
      product_id = optional(string)
      id         = optional(string)
      name       = optional(string)
      key        = optional(string)
      lz_key     = optional(string)
    }))
    api_management = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_product_group" {
  description = "Map of business-keyed settings for Associations that grant developer portal groups visibility and access to APIM products. Each value follows modules/apim/api_management_product_group/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    product_id          = optional(string)
    group_name          = optional(string)
    api_management_name = optional(string)
    resource_group_name = optional(string)
    product = optional(object({
      product_id = optional(string)
      id         = optional(string)
      name       = optional(string)
      key        = optional(string)
      lz_key     = optional(string)
    }))
    group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    api_management = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_product_tag" {
  description = "Map of business-keyed settings for Associations that label existing APIM products with service tags. Each value follows modules/apim/api_management_product_tag/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_management_product_id = optional(string)
    name                      = optional(string)
    api_management_name       = optional(string)
    resource_group_name       = optional(string)
    product = optional(object({
      product_id = optional(string)
      id         = optional(string)
      name       = optional(string)
      key        = optional(string)
      lz_key     = optional(string)
    }))
    tag = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    api_management = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_redis_cache" {
  description = "Map of business-keyed settings for External Redis cache connections registered with APIM; Redis instances are created separately. Each value follows modules/apim/api_management_redis_cache/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name              = string
    connection_string = optional(string)
    api_management_id = optional(string)
    cache_location    = optional(string, "default")
    description       = optional(string)
    redis_cache_id    = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    redis_cache = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_standalone_gateway" {
  description = "Map of business-keyed settings for Independently managed APIM gateway instances, including SKU, location and network attachment; these are distinct from self-hosted gateway registrations. Each value follows modules/apim/api_management_standalone_gateway/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                 = string
    location             = optional(string)
    region               = optional(string)
    resource_group_name  = optional(string)
    backend_subnet_id    = optional(string)
    virtual_network_type = optional(string)
    tags                 = optional(map(string))
    sku = object({
      name     = string
      capacity = optional(number, 1)
    })
    resource_group = optional(object({
      name   = optional(string)
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    subnet = optional(object({
      id       = optional(string)
      vnet_key = optional(string)
      key      = optional(string)
      lz_key   = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_tag" {
  description = "Map of business-keyed settings for Service-level tags used to categorize APIs, operations and products through the corresponding association collections. Each value follows modules/apim/api_management_tag/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name              = string
    display_name      = optional(string)
    api_management_id = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "api_management_authorization_server" {
  description = "Map of business-keyed settings for Registrations of existing OAuth 2.0 authorization servers, including authorization/token endpoints and client authentication. Each value follows modules/apim/api_management_authorization_server/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                         = string
    display_name                 = string
    authorization_endpoint       = string
    authorization_methods        = set(string)
    client_id                    = string
    client_registration_endpoint = string
    grant_types                  = set(string)
    bearer_token_sending_methods = optional(set(string))
    client_authentication_method = optional(set(string))
    client_secret                = optional(string)
    default_scope                = optional(string)
    description                  = optional(string)
    resource_owner_password      = optional(string)
    resource_owner_username      = optional(string)
    support_state                = optional(bool)
    token_endpoint               = optional(string)
    token_body_parameter = optional(list(object({
      name  = string
      value = string
    })), [])
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_email_template" {
  description = "Map of business-keyed settings for Overrides of predefined APIM notification email templates, including template identifier, subject and message body. Each value follows modules/apim/api_management_email_template/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    template_name       = string
    subject             = string
    body                = string
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_identity_provider_aad" {
  description = "Map of business-keyed settings for Microsoft Entra ID sign-in configuration for the APIM developer portal, including application credentials and tenant selection. Each value follows modules/apim/api_management_identity_provider_aad/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    client_id           = string
    client_secret       = string
    allowed_tenants     = list(string)
    client_library      = optional(string)
    signin_tenant       = optional(string)
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_identity_provider_aadb2c" {
  description = "Map of business-keyed settings for Azure AD B2C sign-in configuration for the APIM developer portal, including application credentials, tenant and user-flow policies. Each value follows modules/apim/api_management_identity_provider_aadb2c/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    client_id              = string
    client_secret          = string
    allowed_tenant         = string
    authority              = string
    signin_tenant          = string
    signin_policy          = string
    signup_policy          = string
    client_library         = optional(string)
    password_reset_policy  = optional(string)
    profile_editing_policy = optional(string)
    api_management_name    = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_identity_provider_facebook" {
  description = "Map of business-keyed settings for Facebook sign-in configuration for the APIM developer portal using the registered application's credentials. Each value follows modules/apim/api_management_identity_provider_facebook/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    app_id              = string
    app_secret          = string
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_identity_provider_google" {
  description = "Map of business-keyed settings for Google sign-in configuration for the APIM developer portal using the registered application's credentials. Each value follows modules/apim/api_management_identity_provider_google/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    client_id           = string
    client_secret       = string
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_identity_provider_microsoft" {
  description = "Map of business-keyed settings for Microsoft account sign-in configuration for the APIM developer portal using the registered application's credentials. Each value follows modules/apim/api_management_identity_provider_microsoft/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    client_id           = string
    client_secret       = string
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_identity_provider_twitter" {
  description = "Map of business-keyed settings for Twitter sign-in configuration for the APIM developer portal using the registered application's credentials. Each value follows modules/apim/api_management_identity_provider_twitter/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_key             = string
    api_secret_key      = string
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_notification_recipient_email" {
  description = "Map of business-keyed settings for Email addresses subscribed to selected APIM notification types; these do not change the service publisher address. Each value follows modules/apim/api_management_notification_recipient_email/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    email             = string
    notification_type = string
    api_management_id = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_notification_recipient_user" {
  description = "Map of business-keyed settings for Existing APIM users subscribed to selected notification types; user accounts are managed separately. Each value follows modules/apim/api_management_notification_recipient_user/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    notification_type = string
    user_id           = optional(string)
    user = optional(object({
      user_id = optional(string)
      key     = optional(string)
      lz_key  = optional(string)
    }))
    api_management_id = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_openid_connect_provider" {
  description = "Map of business-keyed settings for Registrations of existing OpenID Connect providers, including metadata discovery endpoints and client credentials. Each value follows modules/apim/api_management_openid_connect_provider/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                = string
    display_name        = string
    client_id           = string
    client_secret       = string
    metadata_endpoint   = string
    description         = optional(string)
    api_management_name = optional(string)
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_workspace" {
  description = "Map of business-keyed settings for Workspaces that organize APIs and related configuration within a shared APIM service. Each value follows modules/apim/api_management_workspace/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name              = string
    display_name      = string
    description       = optional(string)
    api_management_id = optional(string)
    api_management = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_workspace_api_version_set" {
  description = "Map of business-keyed settings for API version groupings and version-selection rules scoped to an APIM workspace. Each value follows modules/apim/api_management_workspace_api_version_set/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                        = string
    display_name                = string
    versioning_scheme           = string
    description                 = optional(string)
    version_header_name         = optional(string)
    version_query_name          = optional(string)
    api_management_workspace_id = optional(string)
    api_management_workspace = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_workspace_certificate" {
  description = "Map of business-keyed settings for Certificates registered within an APIM workspace from certificate data or Key Vault references. Each value follows modules/apim/api_management_workspace_certificate/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                    = string
    certificate_data_base64 = optional(string)
    password                = optional(string)
    key_vault_secret_id     = optional(string)
    key_vault_secret = optional(object({
      certificate_key         = optional(string)
      certificate_request_key = optional(string)
      lz_key                  = optional(string)
    }))
    user_assigned_identity_client_id = optional(string)
    secret_name                      = optional(string)
    key_vault = optional(object({
      key    = string
      lz_key = optional(string)
    }))
    managed_identity = optional(object({
      key    = string
      lz_key = optional(string)
    }))
    api_management_workspace_id = optional(string)
    api_management_workspace = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_workspace_named_value" {
  description = "Map of business-keyed settings for Workspace-scoped policy values, including plain text, secrets and Key Vault references. Each value follows modules/apim/api_management_workspace_named_value/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name         = string
    display_name = string
    secret       = optional(bool, false)
    tags         = optional(list(string))
    value        = optional(string)
    value_from_key_vault = optional(object({
      secret_id          = optional(string)
      identity_client_id = optional(string)
      secret_name        = optional(string)
      key_vault = optional(object({
        key    = string
        lz_key = optional(string)
      }))
      managed_identity = optional(object({
        key    = string
        lz_key = optional(string)
      }))
    }))
    api_management_workspace_id = optional(string)
    api_management_workspace = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_workspace_policy" {
  description = "Map of business-keyed settings for Workspace-scope XML policies, supplied inline or through a publicly accessible policy document. Each value follows modules/apim/api_management_workspace_policy/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    xml_content                 = optional(string)
    xml_link                    = optional(string)
    api_management_workspace_id = optional(string)
    api_management_workspace = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_workspace_policy_fragment" {
  description = "Map of business-keyed settings for Reusable XML policy fragments defined within an APIM workspace. Each value follows modules/apim/api_management_workspace_policy_fragment/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    name                        = string
    xml_content                 = string
    xml_format                  = optional(string, "xml")
    description                 = optional(string)
    api_management_workspace_id = optional(string)
    api_management_workspace = optional(object({
      id     = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }))
  }))
  default = {}
}

variable "api_management_product_policy" {
  description = "Map of business-keyed settings for Product-scope XML policies managed independently of product creation; do not also manage the same policy through embedded product settings. Each value follows modules/apim/api_management_product_policy/variables.tf. Defaults to an empty map, which creates none."
  type = map(object({
    api_management = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    resource_group_name = optional(string)
    resource_group = optional(object({
      name   = optional(string)
      key    = optional(string)
      lz_key = optional(string)
    }))
    product_id = optional(string)
    product = optional(object({
      key    = string
      lz_key = optional(string)
    }))
    xml_content = optional(string)
    xml_link    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  }))
  default = {}
}

variable "digital_twins_instances" {
  description = "Digital Twins Instances"
  type        = any
  default     = {}
}

variable "digital_twins_endpoint_eventhubs" {
  description = "Digital Twins Endpoints Eventhubs"
  type        = any
  default     = {}
}

variable "digital_twins_endpoint_eventgrids" {
  description = "Digital Twins Endpoints Eventgrid"
  type        = any
  default     = {}
}

variable "digital_twins_endpoint_servicebuses" {
  description = "Digital Twins Endpoints Service Bus"
  type        = any
  default     = {}
}

variable "eventgrid_domain" {
  type    = any
  default = {}
}

variable "eventgrid_topic" {
  type    = any
  default = {}
}

variable "eventgrid_event_subscription" {
  type    = any
  default = {}
}

variable "eventgrid_domain_topic" {
  type    = any
  default = {}
}

variable "eventgrid_system_topic" {
  type    = any
  default = {}
}

variable "eventgrid_system_event_subscription" {
  type    = any
  default = {}
}

variable "relay_hybrid_connection" {
  type    = any
  default = {}
}

variable "relay_namespace" {
  type    = any
  default = {}
}

variable "runbooks" {
  type    = any
  default = {}
}

variable "resource_provider_registration" {
  type    = any
  default = {}
}

variable "iot_security_solution" {
  type    = any
  default = {}
}

variable "iot_security_device_group" {
  type    = any
  default = {}
}

variable "iot_central_application" {
  type    = any
  default = {}
}

variable "iot_hub" {
  type    = any
  default = {}
}

variable "iot_hub_dps" {
  type    = any
  default = {}
}

variable "iot_hub_shared_access_policy" {
  type    = any
  default = {}
}

variable "iot_dps_certificate" {
  type    = any
  default = {}
}

variable "iot_dps_shared_access_policy" {
  type    = any
  default = {}
}

variable "iot_hub_consumer_groups" {
  type    = any
  default = {}
}

variable "iot_hub_certificate" {
  type    = any
  default = {}
}
