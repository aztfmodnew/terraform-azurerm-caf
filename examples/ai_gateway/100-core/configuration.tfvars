global_settings = {
  default_region = "region1"
  regions = {
    region1     = "westeurope"
    cosmos_test = "francecentral"
  }
  environment   = "demo"
  random_length = 4
  inherit_tags  = true
  tags = {
    architecture = "ai-gateway"
    lifecycle    = "example"
  }
}

# Required for the generated Application Insights alert and AzAPI API Center.
provider_azurerm_resource_providers_to_register = ["Microsoft.AlertsManagement", "Microsoft.ApiCenter"]

resource_groups = {
  ai_gateway = {
    name   = "ai-gateway-core"
    region = "region1"
  }
}

vnets = {
  ai_gateway = {
    resource_group_key = "ai_gateway"
    vnet = {
      name          = "ai-gateway"
      address_space = ["10.40.0.0/16"]
    }
    subnets = {
      gateway = {
        name              = "gateway"
        cidr              = ["10.40.2.0/24"]
        nsg_key           = "gateway"
        service_endpoints = ["Microsoft.Storage", "Microsoft.Sql", "Microsoft.KeyVault", "Microsoft.EventHub"]
      }
      private_endpoints = {
        name                              = "private-endpoints"
        cidr                              = ["10.40.1.0/24"]
        private_endpoint_network_policies = "Disabled"
      }
    }
  }
}

network_security_group_definition = {
  gateway = {
    name               = "ai-gateway"
    version            = 0
    resource_group_key = "ai_gateway"
    # Default outbound rules retain access to APIM platform dependencies.
    # Inbound gateway traffic stays within the VNet; only the Azure control
    # plane and load-balancer probes have service-tag ingress.
    nsg = [
      {
        name                       = "ApiManagement-ControlPlane"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "3443"
        source_address_prefix      = "ApiManagement"
        destination_address_prefix = "VirtualNetwork"
      },
      {
        name                       = "AzureLoadBalancer-Probes"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "6390"
        source_address_prefix      = "AzureLoadBalancer"
        destination_address_prefix = "VirtualNetwork"
      },
      {
        name                       = "Private-Gateway"
        priority                   = 120
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "VirtualNetwork"
        destination_address_prefix = "VirtualNetwork"
      }
    ]
  }
}

private_dns = {
  cognitive_services = {
    name               = "privatelink.cognitiveservices.azure.com"
    resource_group_key = "ai_gateway"
    vnet_links = {
      ai_gateway = {
        name     = "cognitive-services-ai-gateway"
        vnet_key = "ai_gateway"
      }
    }
  }
  openai = {
    name               = "privatelink.openai.azure.com"
    resource_group_key = "ai_gateway"
    vnet_links = {
      ai_gateway = {
        name     = "openai-ai-gateway"
        vnet_key = "ai_gateway"
      }
    }
  }
  services_ai = {
    name               = "privatelink.services.ai.azure.com"
    resource_group_key = "ai_gateway"
    vnet_links = {
      ai_gateway = {
        name     = "services-ai-gateway"
        vnet_key = "ai_gateway"
      }
    }
  }
}

managed_identities = {
  gateway = {
    name               = "ai-gateway"
    resource_group_key = "ai_gateway"
  }
  foundry = {
    name               = "foundry-project"
    resource_group_key = "ai_gateway"
  }
}

log_analytics = {
  ai_gateway = {
    name                            = "ai-gateway"
    resource_group_key              = "ai_gateway"
    region                          = "region1"
    sku                             = "PerGB2018"
    retention_in_days               = 30
    allow_resource_only_permissions = true
  }
}

azurerm_application_insights = {
  ai_gateway = {
    name               = "ai-gateway"
    resource_group_key = "ai_gateway"
    region             = "region1"
    application_type   = "web"
    log_analytics_workspace = {
      key = "ai_gateway"
    }
  }
}

ai_services = {
  foundry = {
    name                          = "ai-gateway"
    resource_group_key            = "ai_gateway"
    region                        = "region1"
    sku_name                      = "S0"
    custom_subdomain_name         = "ais-ai-gateway-core"
    project_management_enabled    = true
    local_auth_enabled            = false
    public_network_access_enabled = false
    network_acls = {
      default_action = "Deny"
    }
    identity = {
      type = "SystemAssigned"
    }
    private_endpoints = {
      account = {
        name       = "pe-ai-services"
        vnet_key   = "ai_gateway"
        subnet_key = "private_endpoints"
        private_service_connection = {
          name                 = "pe-ai-services"
          is_manual_connection = false
        }
        private_dns = {
          zone_group_name = "ai-services"
          keys            = ["cognitive_services", "openai", "services_ai"]
        }
      }
    }
    diagnostic_profiles = {
      operations = {
        name             = "ai-services"
        definition_key   = "ai_services"
        destination_type = ["log_analytics"]
        destination_key  = "ai_gateway"
      }
    }
  }
}

cognitive_account_project = {
  ai_gateway = {
    name                  = "ai-gateway"
    display_name          = "AI Gateway"
    description           = "Foundry project for the complete AI Gateway landing zone."
    cognitive_account_key = "foundry"
    identity = {
      type                  = "UserAssigned"
      managed_identity_keys = ["foundry"]
    }
  }
}

cognitive_deployment = {
  chat = {
    name                  = "chat"
    cognitive_account_key = "foundry"
    model = {
      format  = "OpenAI"
      name    = "gpt-5-mini"
      version = "2025-08-07"
    }
    sku = {
      name     = "GlobalStandard"
      capacity = 1
    }
  }
}

api_management = {
  ai_gateway = {
    name            = "ai-gateway-core"
    region          = "region1"
    resource_group  = { key = "ai_gateway" }
    publisher_name  = "AI Platform"
    publisher_email = "owner@example.invalid"
    # Developer is for this isolated lifecycle example, not production SLA.
    sku_name             = "Developer_1"
    virtual_network_type = "Internal"
    virtual_network_configuration = {
      vnet_key   = "ai_gateway"
      subnet_key = "gateway"
    }
    internal_gateway_private_dns = {
      vnet_links = {
        ai_gateway = { vnet_key = "ai_gateway" }
      }
    }
    # This provider flag governs management-plane access, not gateway ingress.
    # Internal injection keeps the gateway private and reaches Foundry's PE.
    public_network_access_enabled = true
    identity = {
      type                  = "SystemAssigned, UserAssigned"
      managed_identity_keys = ["gateway"]
    }
    diagnostic_profiles = {
      platform = {
        name                           = "apim-platform"
        definition_key                 = "api_management"
        destination_type               = ["log_analytics"]
        destination_key                = "ai_gateway"
        log_analytics_destination_type = "Dedicated"
      }
    }
  }
}

api_management_ai_backend = {
  foundry = {
    name        = "foundry-chat"
    api_version = "2025-09-01-preview"
    # The public operation already includes /openai; do not append it twice.
    endpoint_path    = ""
    api_management   = { key = "ai_gateway" }
    resource_group   = { key = "ai_gateway" }
    ai_services      = { key = "foundry" }
    managed_identity = { key = "gateway" }
    description      = "Foundry endpoint resolved from the composed AI Services account."
  }
}

api_management_backend_pool = {
  chat = {
    name        = "ai-chat-pool"
    api_version = "2025-09-01-preview"
    api_management = {
      key = "ai_gateway"
    }
    resource_group = {
      key = "ai_gateway"
    }
    services = [
      {
        key      = "foundry"
        source   = "ai_backends"
        weight   = 100
        priority = 1
      }
    ]
    failure_response_status_code = 503
  }
}

api_management_api = {
  chat = {
    name         = "ai-chat"
    display_name = "AI Chat API"
    revision     = "1"
    path         = "ai"
    protocols    = ["https"]
    # The API policy selects the composed backend pool; no fallback URL.
    subscription_required = true
    api_management        = { key = "ai_gateway" }
    resource_group        = { key = "ai_gateway" }
  }
}

api_management_api_operation = {
  chat_completions = {
    operation_id   = "chat-completions"
    display_name   = "Chat completions"
    method         = "POST"
    url_template   = "/openai/deployments/{deployment}/chat/completions"
    description    = "OpenAI-compatible chat-completions operation."
    api            = { key = "chat" }
    api_management = { key = "ai_gateway" }
    resource_group = { key = "ai_gateway" }
    template_parameters = {
      deployment = {
        name        = "deployment"
        required    = true
        type        = "string"
        description = "Name of the deployed Foundry model."
      }
    }
  }
}

api_management_named_value = {
  # Example placeholders so the example deploys for anyone; replace them for real use.
  # The "common" issuer is the multi-tenant Microsoft Entra endpoint: validate-jwt accepts
  # tokens issued by any tenant unless restricted. For production, point jwt-issuer at your
  # tenant (https://login.microsoftonline.com/<tenant-id>/v2.0), add <issuers> to the
  # validate-jwt policy, and set jwt-audience to the real application (client) ID or
  # App ID URI. Note that openid-config appends /.well-known/openid-configuration to
  # the named value.
  jwt_issuer = {
    name           = "jwt-issuer"
    display_name   = "jwt-issuer"
    value          = "https://login.microsoftonline.com/common/v2.0"
    api_management = { key = "ai_gateway" }
    resource_group = { key = "ai_gateway" }
  }
  jwt_audience = {
    name           = "jwt-audience"
    display_name   = "jwt-audience"
    value          = "00000000-0000-0000-0000-000000000000"
    api_management = { key = "ai_gateway" }
    resource_group = { key = "ai_gateway" }
  }
  request_limit = {
    name           = "ai-request-limit"
    display_name   = "ai-request-limit"
    value          = "60"
    api_management = { key = "ai_gateway" }
    resource_group = { key = "ai_gateway" }
  }
}

api_management_policy_fragment = {
  ai_access = {
    name           = "ai-access"
    description    = "Mock-safe JWT, managed-identity, and subscription rate policy."
    api_management = { key = "ai_gateway" }
    value          = <<-XML
      <fragment>
        <validate-jwt header-name="Authorization" require-scheme="Bearer">
          <openid-config url="{{jwt-issuer}}/.well-known/openid-configuration" />
          <audiences><audience>{{jwt-audience}}</audience></audiences>
        </validate-jwt>
        <authentication-managed-identity resource="https://cognitiveservices.azure.com" />
        <rate-limit-by-key calls="{{ai-request-limit}}" renewal-period="60" counter-key="@(context.Subscription?.Id ?? context.Request.IpAddress)" />
      </fragment>
    XML
  }
}

api_management_api_policy = {
  chat = {
    api            = { key = "chat" }
    api_management = { key = "ai_gateway" }
    resource_group = { key = "ai_gateway" }
    caf_policy_references = {
      policy_fragment_key = "ai_access"
      backend_pool_key    = "chat"
    }
  }
}

api_management_product = {
  ai_consumers = {
    product_id            = "ai-consumers"
    display_name          = "AI Consumers"
    published             = true
    subscription_required = true
    approval_required     = true
    subscriptions_limit   = 100
    api_management        = { key = "ai_gateway" }
    resource_group        = { key = "ai_gateway" }
  }
}

api_management_product_api = {
  chat = {
    product        = { key = "ai_consumers" }
    api            = { key = "chat" }
    api_management = { key = "ai_gateway" }
    resource_group = { key = "ai_gateway" }
  }
}

api_management_subscription = {
  ai_consumer = {
    display_name   = "AI Consumer"
    state          = "submitted"
    api_management = { key = "ai_gateway" }
    resource_group = { key = "ai_gateway" }
    product        = { key = "ai_consumers" }
  }
}

event_hub_namespaces = {
  usage = {
    name                          = "ai-gateway-core"
    resource_group_key            = "ai_gateway"
    region                        = "region1"
    sku                           = "Standard"
    local_authentication_enabled  = false
    public_network_access_enabled = true
    minimum_tls_version           = "1.2"
  }
}

event_hubs = {
  usage = {
    name                    = "gateway-usage"
    resource_group_key      = "ai_gateway"
    event_hub_namespace_key = "usage"
    partition_count         = 4
    message_retention       = 1
  }
}

event_hub_consumer_groups = {
  usage_processor = {
    name                    = "usage-processors"
    resource_group_key      = "ai_gateway"
    event_hub_namespace_key = "usage"
    event_hub_name_key      = "usage"
  }
}

api_management_logger = {
  eventhub = {
    name        = "gateway-events"
    description = "Identity-authenticated gateway usage logger."
    api_management = {
      key = "ai_gateway"
    }
    resource_group = {
      key = "ai_gateway"
    }
    eventhub = {
      event_hub_namespace = { key = "usage" }
      event_hub           = { key = "usage" }
      managed_identity    = { key = "gateway" }
    }
  }
  application_insights = {
    name        = "logger-application-insights"
    description = "Workspace-backed APIM telemetry."
    api_management = {
      key = "ai_gateway"
    }
    resource_group = {
      key = "ai_gateway"
    }
    resource = {
      key = "ai_gateway"
    }
    application_insights = {
      key = "ai_gateway"
    }
  }
}

api_management_diagnostic = {
  application_insights = {
    identifier = "applicationinsights"
    api_management = {
      key = "ai_gateway"
    }
    resource_group = {
      key = "ai_gateway"
    }
    api_management_logger = {
      key = "application_insights"
    }
    sampling_percentage       = 100
    always_log_errors         = true
    log_client_ip             = false
    http_correlation_protocol = "W3C"
    verbosity                 = "information"
  }
}

api_management_api_diagnostic = {
  chat = {
    identifier = "applicationinsights"
    api_management = {
      key = "ai_gateway"
    }
    resource_group = {
      key = "ai_gateway"
    }
    api = {
      key = "chat"
    }
    api_management_logger = {
      key = "application_insights"
    }
    sampling_percentage       = 100
    always_log_errors         = true
    log_client_ip             = false
    http_correlation_protocol = "W3C"
    verbosity                 = "information"
  }
}

storage_accounts = {
  logic_app_runtime = {
    name                     = "aigatewayruntime"
    resource_group_key       = "ai_gateway"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    min_tls_version          = "TLS1_2"
  }
}

service_plans = {
  usage_processor = {
    name               = "ai-gateway-usage"
    resource_group_key = "ai_gateway"
    os_type            = "Windows"
    sku_name           = "WS1"
  }
}

cosmos_dbs = {
  usage = {
    name                         = "ai-gateway-usage"
    region                       = "cosmos_test"
    resource_group_key           = "ai_gateway"
    offer_type                   = "Standard"
    kind                         = "GlobalDocumentDB"
    automatic_failover_enabled   = true
    local_authentication_enabled = false
    consistency_policy = {
      consistency_level = "Session"
    }
    geo_locations = {
      primary = {
        region            = "cosmos_test"
        failover_priority = 0
        zone_redundant    = false
      }
    }
    sql_databases = {
      usage = {
        name        = "ai-gateway-usage"
        add_rnd_num = false
        throughput  = 400
        containers = {
          records = {
            name                  = "usage-records"
            partition_key_paths   = ["/tenantId"]
            partition_key_version = 2
            default_ttl           = 2592000
          }
          rollups = {
            name                  = "usage-rollups"
            partition_key_paths   = ["/tenantId"]
            partition_key_version = 2
            default_ttl           = 31536000
          }
        }
      }
    }
    diagnostic_profiles = {
      operations = {
        name                           = "cosmos-usage"
        definition_key                 = "cosmos_usage"
        destination_type               = ["log_analytics"]
        destination_key                = "ai_gateway"
        log_analytics_destination_type = "Dedicated"
      }
    }
  }
}

logic_app_standard = {
  usage_processor = {
    name                = "ai-gateway-usage"
    resource_group_key  = "ai_gateway"
    service_plan_key    = "usage_processor"
    storage_account_key = "logic_app_runtime"
    version             = "~4"
    https_only          = true
    identity = {
      type = "SystemAssigned"
    }
    app_settings = {
      FUNCTIONS_WORKER_RUNTIME = "dotnet"
      COSMOS_DATABASE_NAME     = "ai-gateway-usage"
      USAGE_RECORDS_CONTAINER  = "usage-records"
      USAGE_ROLLUPS_CONTAINER  = "usage-rollups"
      # Consumed by the separately deployed workflow; no workflow package is included.
      USAGE_CONSUMER_GROUP = "usage-processors"
    }
    dynamic_app_settings = {
      COSMOS_ACCOUNT_ENDPOINT = {
        cosmos_dbs = {
          usage = {
            attribute_key = "endpoint"
          }
        }
      }
      EVENT_HUB_NAMESPACE_NAME = {
        event_hub_namespaces = {
          usage = {
            attribute_key = "name"
          }
        }
      }
      EVENT_HUB_NAME = {
        event_hubs = {
          usage = {
            attribute_key = "name"
          }
        }
      }
      APPLICATIONINSIGHTS_CONNECTION_STRING = {
        azurerm_application_insights = {
          ai_gateway = {
            attribute_key = "connection_string"
          }
        }
      }
    }
    diagnostic_profiles = {
      operations = {
        name             = "logic-usage"
        definition_key   = "logic_app_usage"
        destination_type = ["log_analytics"]
        destination_key  = "ai_gateway"
      }
    }
  }
}

diagnostics_definition = {
  api_management = {
    name = "apim-platform"
    categories = {
      log    = [["GatewayLogs", true, false, 0]]
      metric = [["AllMetrics", true, false, 0]]
    }
  }
  ai_services = {
    name = "ai-services"
    categories = {
      log    = [["Audit", true, false, 0]]
      metric = [["AllMetrics", true, false, 0]]
    }
  }
  cosmos_usage = {
    name = "cosmos-usage"
    categories = {
      log    = [["DataPlaneRequests", true, false, 0]]
      metric = [["Requests", true, false, 0]]
    }
  }
  logic_app_usage = {
    name = "logic-usage"
    categories = {
      metric = [["AllMetrics", true, false, 0]]
    }
  }
}

diagnostics_destinations = {
  log_analytics = {
    ai_gateway = {
      log_analytics_key = "ai_gateway"
    }
  }
}

role_mapping = {
  built_in_role_mapping = {
    ai_services = {
      foundry = {
        "Cognitive Services OpenAI User" = {
          api_management = {
            keys = ["ai_gateway"]
          }
          managed_identities = {
            keys = ["gateway", "foundry"]
          }
        }
      }
    }
    event_hub_namespaces = {
      usage = {
        "Azure Event Hubs Data Sender" = {
          managed_identities = {
            keys = ["gateway"]
          }
        }
        "Azure Event Hubs Data Receiver" = {
          logic_app_standard = {
            keys = ["usage_processor"]
          }
        }
      }
    }
    storage_accounts = {
      logic_app_runtime = {
        "Storage Blob Data Contributor" = {
          logic_app_standard = {
            keys = ["usage_processor"]
          }
        }
        "Storage Queue Data Contributor" = {
          logic_app_standard = {
            keys = ["usage_processor"]
          }
        }
      }
    }
  }
}

cosmosdb_role_mapping = {
  built_in_role_mapping = {
    cosmosdb_accounts = {
      usage = {
        "Cosmos DB Built-in Data Contributor" = {
          logic_app_standard = {
            keys               = ["usage_processor"]
            resource_group_key = "ai_gateway"
          }
        }
      }
    }
  }
}

api_center = {
  ai_gateway = {
    name           = "ai-gateway"
    resource_group = { key = "ai_gateway" }
    identity = {
      type = "SystemAssigned"
    }
    workspaces = {
      default = {
        create = false
        name   = "default"
        title  = "Default"
        environments = {
          production = {
            name        = "production"
            title       = "Production"
            kind        = "production"
            description = "Production AI Gateway APIM environment."
            server = {
              type                   = "Azure API Management"
              management_portal_uris = ["https://portal.azure.com"]
            }
          }
        }
        apis = {
          chat = {
            name        = "ai-chat"
            title       = "AI Chat API"
            kind        = "rest"
            description = "OpenAI-compatible AI Gateway chat contract."
            versions = {
              v01 = {
                name            = "v01"
                title           = "Version 1"
                lifecycle_stage = "production"
                definitions = {
                  openapi = {
                    name        = "openapi"
                    title       = "OpenAPI definition"
                    description = "Inline API contract; replace request shapes for the selected model."
                    specification = {
                      format  = "inline"
                      name    = "openapi"
                      version = "3.0"
                      value   = <<-JSON
                        {
                          "openapi": "3.0.0",
                          "info": {
                            "title": "AI Chat API",
                            "version": "1.0.0"
                          },
                          "paths": {
                            "/openai/deployments/{deployment}/chat/completions": {
                              "post": {
                                "operationId": "chat-completions",
                                "parameters": [
                                  {
                                    "name": "deployment",
                                    "in": "path",
                                    "required": true,
                                    "schema": { "type": "string" }
                                  }
                                ],
                                "responses": {
                                  "200": { "description": "Successful chat completion" }
                                }
                              }
                            }
                          }
                        }
                      JSON
                    }
                  }
                }
              }
            }
            deployments = {
              production = {
                name        = "production"
                title       = "Production APIM"
                description = "APIM deployment registered by the core composition."
                state       = "active"
                environment = { key = "production" }
                definition = {
                  version_key = "v01"
                  key         = "openapi"
                }
                server = {
                  # Resolve the CAF-generated gateway URL, including its random suffix.
                  api_management = {
                    key  = "ai_gateway"
                    path = "ai"
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
