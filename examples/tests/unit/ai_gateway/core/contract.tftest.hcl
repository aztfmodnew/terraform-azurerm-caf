mock_provider "azurerm" {
  source = "./tests/mock_data"

  mock_resource "azurerm_api_management" {
    override_during = plan
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.ApiManagement/service/gateway"
      identity = {
        principal_id = "00000000-0000-0000-0000-000000000001"
        tenant_id    = "00000000-0000-0000-0000-000000000000"
      }
      private_ip_addresses = ["10.40.2.5"]
      gateway_url          = "https://apim-ai-gateway-core-e5f6.azure-api.net"
    }
  }

  mock_resource "azurerm_logic_app_standard" {
    override_during = plan
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.Web/sites/usage-processor"
      identity = {
        principal_id = "00000000-0000-0000-0000-000000000002"
        tenant_id    = "00000000-0000-0000-0000-000000000000"
      }
    }
  }

  mock_resource "azurerm_cognitive_account" {
    override_during = plan
    defaults = {
      id       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.CognitiveServices/accounts/foundry"
      endpoint = "https://foundry.example.invalid"
    }
  }

  mock_resource "azurerm_eventhub_namespace" {
    override_during = plan
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.EventHub/namespaces/usage"
    }
  }

  mock_resource "azurerm_storage_account" {
    override_during = plan
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.Storage/storageAccounts/usageruntime"
    }
  }
}

mock_provider "azurerm" {
  alias  = "vhub"
  source = "./tests/mock_data"
}

mock_provider "azuread" {
  source = "./tests/mock_data"
}

mock_provider "azapi" {
  source = "./tests/mock_data"
}

mock_provider "external" {
  source = "./tests/mock_data"
}

override_data {
  target          = module.example.module.api_center["ai_gateway"].data.azapi_resource.workspaces["default"]
  override_during = plan
  values = {
    id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.ApiCenter/services/catalog/workspaces/default"
  }
}

override_resource {
  target          = module.example.module.api_center["ai_gateway"].azapi_resource.service[0]
  override_during = plan
  values = {
    id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.ApiCenter/services/catalog"
  }
}

override_resource {
  target          = module.example.module.managed_identities["gateway"].azurerm_user_assigned_identity.msi
  override_during = plan
  values = {
    id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.ManagedIdentity/userAssignedIdentities/gateway"
    client_id    = "00000000-0000-0000-0000-000000000003"
    principal_id = "00000000-0000-0000-0000-000000000004"
  }
}

override_resource {
  target          = module.example.module.managed_identities["foundry"].azurerm_user_assigned_identity.msi
  override_during = plan
  values = {
    id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.ManagedIdentity/userAssignedIdentities/foundry"
    client_id    = "00000000-0000-0000-0000-000000000005"
    principal_id = "00000000-0000-0000-0000-000000000006"
  }
}

override_resource {
  target          = module.example.module.api_management["ai_gateway"].azurecaf_name.apim
  override_during = plan
  values          = { result = "apim-ai-gateway-core-e5f6" }
}

override_resource {
  target          = module.example.module.api_management_policy_fragment["ai_access"].azurecaf_name.resource
  override_during = plan
  values          = { result = "fragment-ai-access-a1b2" }
}

override_resource {
  target          = module.example.module.api_management_backend_pool["chat"].azurecaf_name.resource
  override_during = plan
  values          = { result = "backend-ai-chat-pool-c3d4" }
}

run "core_composition_graph" {
  command = plan

  assert {
    condition = (
      contains(keys(module.example.ai_services), "foundry") &&
      contains(keys(module.example.cognitive_account_project), "ai_gateway") &&
      contains(keys(module.example.cognitive_deployment), "chat")
    )
    error_message = "The core graph must instantiate AI Services, a Foundry project, and a model deployment."
  }

  assert {
    condition = (
      contains(keys(module.example.api_management), "ai_gateway") &&
      contains(keys(module.example.api_management_ai_backend), "foundry") &&
      contains(keys(module.example.api_management_backend_pool), "chat") &&
      contains(keys(module.example.api_management_api), "chat") &&
      contains(keys(module.example.api_management_api_operation), "chat_completions") &&
      module.example.api_management_ai_backend["foundry"].url == "https://foundry.example.invalid/" &&
      length(module.example.api_management_backend_pool["chat"].service_ids) == 1
    )
    error_message = "APIM must connect its API and operation to one AI backend through the backend pool."
  }

  assert {
    condition = (
      contains(keys(module.example.api_management_named_value), "jwt_issuer") &&
      contains(keys(module.example.api_management_policy_fragment), "ai_access") &&
      contains(keys(module.example.api_management_api_policy), "chat") &&
      contains(keys(module.example.api_management_product), "ai_consumers") &&
      contains(keys(module.example.api_management_product_api), "chat") &&
      contains(keys(module.example.api_management_subscription), "ai_consumer")
    )
    error_message = "The access contract must include named values, a fragment, API policy, product, association, and subscription."
  }

  assert {
    condition = (
      var.global_settings.random_length == 4 &&
      var.api_management_api_policy.chat.caf_policy_references.policy_fragment_key == "ai_access" &&
      var.api_management_api_policy.chat.caf_policy_references.backend_pool_key == "chat" &&
      strcontains(module.example.api_management_api_policy["chat"].xml_content, "fragment-id=\"fragment-ai-access-a1b2\"") &&
      strcontains(module.example.api_management_api_policy["chat"].xml_content, "backend-id=\"backend-ai-chat-pool-c3d4\"") &&
      length(regexall("__[A-Z_]+__", module.example.api_management_api_policy["chat"].xml_content)) == 0 &&
      var.api_management_api_policy.chat.xml_content == null &&
      var.api_management_api_policy.chat.xml_link == null &&
      module.example.api_management_policy_fragment["ai_access"].name == "fragment-ai-access-a1b2" &&
      module.example.api_management_backend_pool["chat"].name == "backend-ai-chat-pool-c3d4"
    )
    error_message = "The example must generate its standard policy from actual CAF names, without a caller XML override."
  }

  assert {
    condition = (
      var.logic_app_standard.usage_processor.app_settings.FUNCTIONS_WORKER_RUNTIME == "dotnet" &&
      try(var.ai_services.foundry.diagnostic_profiles.operations.log_analytics_destination_type, null) == null &&
      try(var.logic_app_standard.usage_processor.diagnostic_profiles.operations.log_analytics_destination_type, null) == null &&
      var.api_management.ai_gateway.diagnostic_profiles.platform.log_analytics_destination_type == "Dedicated" &&
      var.cosmos_dbs.usage.diagnostic_profiles.operations.log_analytics_destination_type == "Dedicated"
    )
    error_message = "Only the example's Standard Logic App runtime and inapplicable diagnostic destination overrides must change."
  }

  assert {
    condition = (
      contains(keys(module.example.event_hub_namespaces), "usage") &&
      contains(keys(module.example.event_hubs), "usage") &&
      contains(keys(module.example.event_hub_consumer_groups), "usage_processor") &&
      contains(keys(module.example.api_management_logger), "eventhub") &&
      contains(keys(module.example.api_management_logger), "application_insights") &&
      contains(keys(module.example.api_management_api_diagnostic), "chat")
    )
    error_message = "The observability and usage graph must include Event Hubs plus APIM logger and diagnostic resources."
  }

  assert {
    condition = (
      contains(keys(module.example.log_analytics), "ai_gateway") &&
      contains(keys(module.example.application_insights), "ai_gateway") &&
      contains(keys(module.example.cosmos_dbs), "usage") &&
      contains(keys(module.example.logic_app_standard), "usage_processor")
    )
    error_message = "Monitoring, Cosmos usage storage, and the Logic App Standard host must form one graph."
  }

  assert {
    condition = (
      module.example.api_management["ai_gateway"].rbac_id != null &&
      module.example.managed_identities["gateway"].rbac_id != null &&
      module.example.managed_identities["foundry"].rbac_id != null &&
      module.example.logic_app_standard["usage_processor"].rbac_id != null &&
      var.api_management.ai_gateway.identity.type == "SystemAssigned, UserAssigned" &&
      tolist(var.api_management.ai_gateway.identity.managed_identity_keys) == tolist(["gateway"]) &&
      tolist(var.cognitive_account_project.ai_gateway.identity.managed_identity_keys) == tolist(["foundry"]) &&
      var.logic_app_standard.usage_processor.identity.type == "SystemAssigned"
    )
    error_message = "APIM, the gateway/project identities, and the usage processor must expose usable principals through their configured identity contracts."
  }

  assert {
    condition = (
      alltrue([
        for target in values(module.example.role_assignment_targets) :
        target.principal_id != null && target.principal_id != "" &&
        target.scope != null && target.scope != ""
      ]) &&
      anytrue([
        for target in values(module.example.role_assignment_targets) :
        target.principal_id == module.example.managed_identities["gateway"].rbac_id &&
        target.scope == module.example.ai_services["foundry"].id
      ]) &&
      anytrue([
        for target in values(module.example.role_assignment_targets) :
        target.principal_id == module.example.managed_identities["gateway"].rbac_id &&
        target.scope == module.example.event_hub_namespaces["usage"].id
      ]) &&
      anytrue([
        for target in values(module.example.role_assignment_targets) :
        target.principal_id == module.example.logic_app_standard["usage_processor"].rbac_id &&
        target.scope == module.example.storage_accounts["logic_app_runtime"].id
      ]) &&
      tolist(var.cosmosdb_role_mapping.built_in_role_mapping.cosmosdb_accounts.usage["Cosmos DB Built-in Data Contributor"].logic_app_standard.keys) == tolist(["usage_processor"])
    )
    error_message = "Identity RBAC must resolve the gateway and processor principals to the AI, Event Hubs, storage, and Cosmos assignment targets."
  }

  assert {
    condition = (
      var.ai_services.foundry.diagnostic_profiles.operations.destination_type == ["log_analytics"] &&
      var.ai_services.foundry.diagnostic_profiles.operations.destination_key == "ai_gateway" &&
      contains(keys(var.diagnostics_definition), var.ai_services.foundry.diagnostic_profiles.operations.definition_key) &&
      var.api_management.ai_gateway.diagnostic_profiles.platform.destination_type == ["log_analytics"] &&
      contains(keys(var.diagnostics_definition), var.api_management.ai_gateway.diagnostic_profiles.platform.definition_key) &&
      var.cosmos_dbs.usage.diagnostic_profiles.operations.destination_type == ["log_analytics"] &&
      contains(keys(var.diagnostics_definition), var.cosmos_dbs.usage.diagnostic_profiles.operations.definition_key) &&
      var.logic_app_standard.usage_processor.diagnostic_profiles.operations.destination_type == ["log_analytics"] &&
      contains(keys(var.diagnostics_definition), var.logic_app_standard.usage_processor.diagnostic_profiles.operations.definition_key) &&
      alltrue([
        for definition in values(var.diagnostics_definition) :
        length(try(definition.categories.log, [])) + length(try(definition.categories.metric, [])) > 0
      ])
    )
    error_message = "AI Services, APIM, Cosmos DB, and Logic App diagnostics must resolve to the composed Log Analytics destination and non-empty definitions."
  }

  assert {
    condition = (
      contains(keys(module.example.api_center), "ai_gateway") &&
      var.api_center.ai_gateway.workspaces.default.create == false &&
      module.example.api_center["ai_gateway"].workspaces["default"].name == "default" &&
      endswith(module.example.api_center["ai_gateway"].workspaces["default"].id, "/workspaces/default") &&
      length(module.example.api_center["ai_gateway"].apis) == 1 &&
      length(module.example.api_center["ai_gateway"].deployments) == 1 &&
      length(module.example.api_center["ai_gateway"].definitions) == 1
    )
    error_message = "API Center must register the composed API, OpenAPI definition, and APIM deployment."
  }

  assert {
    condition = (
      var.global_settings.random_length == 4 &&
      var.api_center.ai_gateway.workspaces.default.apis.chat.deployments.production.server.api_management.key == "ai_gateway" &&
      var.api_center.ai_gateway.workspaces.default.apis.chat.deployments.production.server.api_management.path == var.api_management_api.chat.path &&
      tolist(module.example.api_center["ai_gateway"].deployments["default/chat/production"].runtime_uris) ==
      tolist(["${module.example.api_management["ai_gateway"].gateway_url}/${var.api_management_api.chat.path}"]) &&
      one(module.example.api_center["ai_gateway"].deployments["default/chat/production"].runtime_uris) ==
      "https://apim-ai-gateway-core-e5f6.azure-api.net/ai"
    )
    error_message = "API Center must receive the composed APIM gateway URL and API path, including the randomized CAF hostname, not a hardcoded pre-suffix URL."
  }

  assert {
    condition = (
      var.api_management.ai_gateway.public_network_access_enabled == true &&
      var.api_management.ai_gateway.sku_name == "Developer_1" &&
      var.api_management.ai_gateway.virtual_network_type == "Internal" &&
      var.api_management.ai_gateway.virtual_network_configuration.vnet_key == "ai_gateway" &&
      var.api_management.ai_gateway.virtual_network_configuration.subnet_key == "gateway" &&
      length(var.api_management.ai_gateway.private_endpoints) == 0 &&
      var.vnets.ai_gateway.subnets.gateway.nsg_key == "gateway" &&
      var.vnets.ai_gateway.subnets.gateway.cidr != var.vnets.ai_gateway.subnets.private_endpoints.cidr &&
      !contains(keys(var.private_dns), "apim") &&
      module.example.api_management_internal_gateway_dns["ai_gateway"].name == "@" &&
      tolist(module.example.api_management_internal_gateway_dns["ai_gateway"].records) == tolist(["10.40.2.5"]) &&
      module.example.api_management_internal_gateway_dns["ai_gateway"].ttl == 300 &&
      var.ai_services.foundry.public_network_access_enabled == false &&
      contains(keys(var.ai_services.foundry.private_endpoints), "account")
    )
    error_message = "APIM must use an NSG-backed dedicated internal subnet, generated private gateway DNS, and no incompatible gateway PE to reach private Foundry."
  }

  assert {
    condition = alltrue([
      for rule in var.network_security_group_definition.gateway.nsg :
      rule.direction == "Inbound" && rule.access == "Allow" &&
      contains(["ApiManagement", "AzureLoadBalancer", "VirtualNetwork"], rule.source_address_prefix)
      ]) && alltrue([
      for port in ["3443", "6390", "443"] :
      contains([for rule in var.network_security_group_definition.gateway.nsg : rule.destination_port_range], port)
    ])
    error_message = "The gateway NSG must allow Azure control-plane/probe traffic and private HTTPS, not Internet ingress."
  }
}

run "runtime_url_reference_modes" {
  command = plan

  variables {
    data_sources = {
      api_management = {
        shared = {
          gateway = {
            id          = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.ApiManagement/service/shared-gateway"
            gateway_url = "https://shared-gateway.example.invalid/"
          }
        }
      }
    }
    api_center = {
      runtime_references = {
        create_service = false
        service_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog"
        workspaces = {
          default = {
            name  = "default"
            title = "Default"
            apis = {
              chat = {
                name  = "chat"
                title = "Chat"
                kind  = "rest"
                deployments = {
                  direct = {
                    name = "direct"
                    server = {
                      runtime_uris = ["https://custom.example.invalid/ai", "https://secondary.example.invalid/ai"]
                    }
                  }
                  remote = {
                    name = "remote"
                    server = {
                      api_management = {
                        key    = "gateway"
                        lz_key = "shared"
                        path   = "/ai/"
                      }
                    }
                  }
                  base = {
                    name = "base"
                    server = {
                      api_management = {
                        key    = "gateway"
                        lz_key = "shared"
                      }
                    }
                  }
                  explicit_precedence = {
                    name = "explicit-precedence"
                    server = {
                      runtime_uris   = ["https://approved.example.invalid/custom"]
                      api_management = { key = "must-not-resolve", lz_key = "missing" }
                    }
                  }
                  empty = {
                    name = "empty"
                    server = {
                      runtime_uris   = []
                      api_management = { key = "must-not-resolve", lz_key = "missing" }
                    }
                  }
                  omitted = {
                    name = "omitted"
                  }
                }
              }
            }
          }
        }
      }
    }
  }

  assert {
    condition = (
      tolist(module.example.api_center["runtime_references"].deployments["default/chat/direct"].runtime_uris) ==
      tolist(["https://custom.example.invalid/ai", "https://secondary.example.invalid/ai"]) &&
      tolist(module.example.api_center["runtime_references"].deployments["default/chat/explicit_precedence"].runtime_uris) ==
      tolist(["https://approved.example.invalid/custom"]) &&
      length(module.example.api_center["runtime_references"].deployments["default/chat/empty"].runtime_uris) == 0 &&
      module.example.api_center["runtime_references"].deployments["default/chat/omitted"].runtime_uris == null
    )
    error_message = "Direct runtime_uris must remain unchanged and override references (including empty lists); an omitted server must stay omitted."
  }

  assert {
    condition = (
      one(module.example.api_center["runtime_references"].deployments["default/chat/remote"].runtime_uris) ==
      "https://shared-gateway.example.invalid/ai" &&
      one(module.example.api_center["runtime_references"].deployments["default/chat/base"].runtime_uris) ==
      "https://shared-gateway.example.invalid"
    )
    error_message = "Runtime references must support remote landing zones, normalize boundary slashes, and allow the gateway base URL without an API path."
  }
}
