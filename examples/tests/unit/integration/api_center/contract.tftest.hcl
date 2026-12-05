mock_provider "azapi" {
  mock_data "azapi_resource" {
    override_during = plan
    defaults = {
      id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog/workspaces/default"
      output = { properties = { title = "Service-owned default" } }
    }
  }
}
mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    override_during = plan
    defaults        = { result = "caf-api-center-resource" }
  }
}

run "stable_api_center_hierarchy" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  variables {
    global_settings = {
      passthrough    = true
      random_length  = 0
      use_slug       = true
      default_region = "region1"
      regions        = { region1 = "westeurope" }
    }
    client_config = {
      landingzone_key = "local"
      subscription_id = "00000000-0000-0000-0000-000000000000"
    }
    remote_objects = {
      resource_groups = {
        local = {
          catalog = {
            name     = "rg-api-center"
            location = "westeurope"
          }
        }
      }
    }
    settings = {
      name           = "ai-api-center"
      resource_group = { key = "catalog" }
      identity = {
        type = "SystemAssigned"
      }
      workspaces = {
        default = {
          name  = "default"
          title = "Default"
          environments = {
            production = {
              name  = "production"
              title = "Production"
              kind  = "production"
              server = {
                type                  = "Azure API Management"
                management_portal_uri = "https://portal.example.invalid"
              }
              onboarding = {
                developer_portal_uri = "https://developer.example.invalid"
              }
            }
          }
          apis = {
            chat = {
              name        = "ai-chat"
              title       = "AI Chat"
              kind        = "rest"
              description = "AI chat API"
              versions = {
                v01 = {
                  name            = "v01"
                  title           = "Version 1"
                  lifecycle_stage = "production"
                  definitions = {
                    openapi = {
                      name  = "openapi"
                      title = "OpenAPI"
                      specification = {
                        format = "inline"
                        value  = "{\"openapi\":\"3.0.0\",\"info\":{\"title\":\"AI Chat\",\"version\":\"1\"},\"paths\":{}}"
                      }
                    }
                  }
                }
              }
              deployments = {
                production = {
                  name        = "production"
                  title       = "Production"
                  state       = "active"
                  environment = { key = "production" }
                  definition = {
                    version_key = "v01"
                    key         = "openapi"
                  }
                  server = {
                    runtime_uris = ["https://gateway.example.invalid/ai"]
                  }
                }
              }
            }
          }
        }
      }
      metadata_schemas = {
        owner = {
          name   = "owner"
          schema = "{\"type\":\"object\",\"properties\":{\"owner\":{\"type\":\"string\"}}}"
          assigned_to = [
            { entity = "api", required = true }
          ]
        }
      }
    }
  }

  assert {
    condition = (
      length(data.azapi_resource.workspaces) == 0 &&
      length(azapi_resource.workspaces) == 1 &&
      azapi_resource.workspaces["default"].name == azurecaf_name.workspaces["default"].result &&
      output.workspaces["default"].name == azurecaf_name.workspaces["default"].result
    )
    error_message = "Omitting workspace create must preserve legacy CAF naming, resource addresses, and outputs."
  }
  assert {
    condition     = azapi_resource.service[0].type == "Microsoft.ApiCenter/services@2024-03-01"
    error_message = "The service must use the stable 2024-03-01 ARM contract and never AzureRM 5.14."
  }
  assert {
    condition     = azapi_resource.service[0].body.identity.type == "SystemAssigned"
    error_message = "System-assigned managed identity must be emitted at the service top level."
  }
  assert {
    condition     = azapi_resource.environments["default/production"].body.properties.kind == "production"
    error_message = "The default workspace must contain the declared production environment."
  }
  assert {
    condition = (
      one(azapi_resource.environments["default/production"].body.properties.server.managementPortalUri) == "https://portal.example.invalid" &&
      one(azapi_resource.environments["default/production"].body.properties.onboarding.developerPortalUri) == "https://developer.example.invalid"
    )
    error_message = "Singular management and developer portal URI inputs must be emitted as ARM URI lists."
  }
  assert {
    condition     = azapi_resource.api_versions["default/chat/v01"].body.properties.lifecycleStage == "production"
    error_message = "The API version must carry the writable lifecycle stage."
  }
  assert {
    condition     = azapi_resource_action.import_specification["default/chat/v01/openapi"].action == "importSpecification"
    error_message = "A definition specification must be imported after the definition resource is created."
  }
  assert {
    condition     = azapi_resource.deployments["default/chat/production"].body.properties.state == "active"
    error_message = "Deployment state must be included in the stable writable body."
  }
  assert {
    condition     = azapi_resource.metadata_schemas["owner"].body.properties.assignedTo[0].entity == "api"
    error_message = "Optional metadata schemas must support API assignments."
  }
}

run "new_service_reads_owned_default_and_parents_children" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  override_resource {
    target          = azapi_resource.service[0]
    override_during = plan
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog"
    }
  }
  override_resource {
    target          = azapi_resource.apis["business/chat"]
    override_during = plan
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog/workspaces/default/apis/chat"
    }
  }
  override_resource {
    target          = azapi_resource.api_versions["business/chat/v01"]
    override_during = plan
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog/workspaces/default/apis/chat/versions/v01"
    }
  }
  override_resource {
    target          = azapi_resource.environments["business/production"]
    override_during = plan
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog/workspaces/default/environments/production"
    }
  }
  override_resource {
    target          = azapi_resource.definitions["business/chat/v01/openapi"]
    override_during = plan
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog/workspaces/default/apis/chat/versions/v01/definitions/openapi"
    }
  }

  variables {
    global_settings = {
      prefixes      = ["prefix"]
      suffixes      = ["suffix"]
      random_length = 4
      passthrough   = false
    }
    client_config = {
      landingzone_key = "local"
      subscription_id = "00000000-0000-0000-0000-000000000000"
    }
    settings = {
      name                = "catalog"
      resource_group_name = "catalog"
      location            = "westeurope"
      workspaces = {
        business = {
          create = false
          name   = "default"
          title  = "Not applied to existing workspace"
          timeouts = {
            read = "10m"
          }
          environments = {
            production = {
              name  = "production"
              title = "Production"
              kind  = "production"
            }
          }
          apis = {
            chat = {
              name  = "chat"
              title = "Chat"
              kind  = "rest"
              versions = {
                v01 = {
                  name            = "v01"
                  title           = "Version 1"
                  lifecycle_stage = "production"
                  definitions = {
                    openapi = {
                      name  = "openapi"
                      title = "OpenAPI"
                    }
                  }
                }
              }
              deployments = {
                production = {
                  name        = "production"
                  environment = { key = "production" }
                  definition  = { version_key = "v01", key = "openapi" }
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
      length(azapi_resource.service) == 1 &&
      length(azapi_resource.workspaces) == 0 &&
      length(azurecaf_name.workspaces) == 0 &&
      length(data.azapi_resource.workspaces) == 1 &&
      data.azapi_resource.workspaces["business"].name == "default" &&
      data.azapi_resource.workspaces["business"].parent_id == azapi_resource.service[0].id &&
      data.azapi_resource.workspaces["business"].timeouts.read == "10m"
    )
    error_message = "A new service must read its literal default without creating or naming another workspace."
  }
  assert {
    condition = (
      output.workspaces["business"].name == "default" &&
      output.workspaces["business"].id == data.azapi_resource.workspaces["business"].id &&
      output.workspaces["business"].properties.title == "Service-owned default" &&
      azapi_resource.environments["business/production"].parent_id == output.workspaces["business"].id &&
      azapi_resource.apis["business/chat"].parent_id == output.workspaces["business"].id &&
      azapi_resource.api_versions["business/chat/v01"].parent_id == azapi_resource.apis["business/chat"].id &&
      azapi_resource.definitions["business/chat/v01/openapi"].parent_id == azapi_resource.api_versions["business/chat/v01"].id &&
      azapi_resource.deployments["business/chat/production"].parent_id == azapi_resource.apis["business/chat"].id
    )
    error_message = "Outputs and the full nested catalog must agree on the resolved workspace while retaining business keys."
  }
  assert {
    condition = (
      azapi_resource.deployments["business/chat/production"].body.properties.environmentId == "/workspaces/default/environments/production" &&
      azapi_resource.deployments["business/chat/production"].body.properties.definitionId == "/workspaces/default/apis/chat/versions/v01/definitions/openapi" &&
      azurecaf_name.apis["business/chat"].prefixes == tolist(["prefix"]) &&
      azurecaf_name.apis["business/chat"].random_length == 4
    )
    error_message = "Deployment references must use the actual default hierarchy without disabling CAF naming for children."
  }
}

run "existing_service_reads_default" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }
  variables {
    global_settings = { prefixes = ["prefix"], random_length = 4 }
    client_config   = { landingzone_key = "local" }
    settings = {
      create_service = false
      service_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog"
      workspaces = {
        default = {
          create = false
          name   = "default"
          title  = "Default"
        }
      }
    }
  }
  assert {
    condition = (
      length(azapi_resource.service) == 0 &&
      length(azapi_resource.workspaces) == 0 &&
      data.azapi_resource.workspaces["default"].parent_id == var.settings.service_id &&
      output.workspaces["default"].name == "default"
    )
    error_message = "An existing service must support the same non-owning workspace lookup."
  }
}

run "null_workspace_create_retains_legacy_resources" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }
  variables {
    global_settings = { prefixes = ["prefix"], random_length = 4 }
    client_config   = { landingzone_key = "local" }
    settings = {
      create_service = false
      service_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/catalog/providers/Microsoft.ApiCenter/services/catalog"
      workspaces = {
        catalog = {
          create = null
          name   = "catalog"
          title  = "Catalog"
        }
      }
    }
  }
  assert {
    condition = (
      length(data.azapi_resource.workspaces) == 0 &&
      azapi_resource.workspaces["catalog"].name == azurecaf_name.workspaces["catalog"].result &&
      azurecaf_name.workspaces["catalog"].prefixes == tolist(["prefix"]) &&
      azurecaf_name.workspaces["catalog"].random_length == 4
    )
    error_message = "Explicit null must use the legacy true default and preserve CAF naming."
  }
}

run "existing_remote_service_supports_child_registration" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  variables {
    global_settings = { passthrough = true, random_length = 0 }
    client_config   = { landingzone_key = "local" }
    remote_objects = {
      api_centers = {
        shared = {
          catalog = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.ApiCenter/services/shared" }
        }
      }
    }
    settings = {
      service = {
        key    = "catalog"
        lz_key = "shared"
      }
      workspaces = {
        default = {
          create = true
          name   = "default"
          title  = "Default"
          environments = {
            production = {
              name  = "production"
              title = "Production"
              kind  = "production"
              server = {
                management_portal_uris = ["https://portal.example.invalid"]
              }
            }
          }
          apis = {
            chat = {
              name  = "ai-chat"
              title = "AI Chat"
              kind  = "rest"
              deployments = {
                production = {
                  name           = "production"
                  environment_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.ApiCenter/services/shared/workspaces/default/environments/production"
                  definition_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.ApiCenter/services/shared/workspaces/default/apis/chat/versions/v01/definitions/openapi"
                }
                relative = {
                  name        = "relative"
                  environment = { id = "/workspaces/default/environments/production" }
                  definition  = { id = "workspaces/default/apis/chat/versions/v01/definitions/openapi" }
                }
              }
            }
          }
        }
      }
    }
  }

  assert {
    condition     = length(azapi_resource.service) == 0 && azapi_resource.workspaces["default"].parent_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.ApiCenter/services/shared"
    error_message = "A remote API Center ID must be usable as the parent without recreating the service."
  }
  assert {
    condition     = one(azapi_resource.environments["default/production"].body.properties.server.managementPortalUri) == "https://portal.example.invalid"
    error_message = "A plural portal URI list must be retained when the singular form is omitted."
  }
  assert {
    condition = (
      azapi_resource.deployments["default/chat/production"].body.properties.environmentId == "/workspaces/default/environments/production" &&
      azapi_resource.deployments["default/chat/production"].body.properties.definitionId == "/workspaces/default/apis/chat/versions/v01/definitions/openapi" &&
      azapi_resource.deployments["default/chat/relative"].body.properties.environmentId == "/workspaces/default/environments/production" &&
      azapi_resource.deployments["default/chat/relative"].body.properties.definitionId == "/workspaces/default/apis/chat/versions/v01/definitions/openapi"
    )
    error_message = "Deployment child references must be relative to the selected API Center service."
  }
}

run "computed_service_id_keeps_count_plan_known" {
  command = plan
  module {
    source = "./tests/unit/integration/api_center/computed_service_id"
  }

  assert {
    condition     = output.workspace_count == 1
    error_message = "A direct service ID computed during apply must not make service and naming counts unknown."
  }
}

run "preview_api_version_is_rejected" {
  command         = plan
  expect_failures = [var.settings]
  module {
    source = "../modules/integration/api_center"
  }

  variables {
    global_settings = {}
    client_config   = { landingzone_key = "local" }
    settings = {
      name        = "api-center"
      api_version = "2024-06-01-preview"
    }
  }
}

run "rbac_id_exposes_system_assigned_principal" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  override_resource {
    target          = azapi_resource.service[0]
    override_during = plan
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-api-center/providers/Microsoft.ApiCenter/services/ai-api-center"
      output = {
        properties = {}
        identity = {
          type        = "SystemAssigned"
          principalId = "00000000-0000-0000-0000-0000000000aa"
          tenantId    = "00000000-0000-0000-0000-0000000000bb"
        }
      }
    }
  }

  variables {
    global_settings = { passthrough = true, random_length = 0, default_region = "region1", regions = { region1 = "westeurope" } }
    client_config   = { landingzone_key = "local", subscription_id = "00000000-0000-0000-0000-000000000000" }
    settings = {
      name                = "ai-api-center"
      resource_group_name = "rg-api-center"
      identity            = { type = "SystemAssigned" }
    }
  }

  assert {
    condition     = output.rbac_id == "00000000-0000-0000-0000-0000000000aa"
    error_message = "rbac_id must expose the service system-assigned principal ID for CAF role mappings."
  }
}

run "rbac_id_is_null_without_identity" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  override_resource {
    target          = azapi_resource.service[0]
    override_during = plan
    values = {
      id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-api-center/providers/Microsoft.ApiCenter/services/ai-api-center"
      output = { properties = {} }
    }
  }

  variables {
    global_settings = { passthrough = true, random_length = 0, default_region = "region1", regions = { region1 = "westeurope" } }
    client_config   = { landingzone_key = "local", subscription_id = "00000000-0000-0000-0000-000000000000" }
    settings = {
      name                = "ai-api-center"
      resource_group_name = "rg-api-center"
    }
  }

  assert {
    condition     = output.rbac_id == null
    error_message = "rbac_id must be null when the service has no identity."
  }
}

run "rbac_id_is_null_for_referenced_service_without_identity" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  variables {
    global_settings = { passthrough = true, random_length = 0 }
    client_config   = { landingzone_key = "local" }
    remote_objects = {
      api_centers = {
        shared = {
          catalog = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.ApiCenter/services/shared" }
        }
      }
    }
    settings = {
      service = {
        key    = "catalog"
        lz_key = "shared"
      }
    }
  }

  assert {
    condition     = output.rbac_id == null
    error_message = "rbac_id must be null-safe for referenced services that expose no identity."
  }
}

run "service_tags_follow_standard_inheritance" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  variables {
    base_tags = true
    global_settings = {
      passthrough    = true
      random_length  = 0
      default_region = "region1"
      regions        = { region1 = "westeurope" }
      tags           = { scope = "global", owner = "global" }
    }
    client_config = { landingzone_key = "local", subscription_id = "00000000-0000-0000-0000-000000000000" }
    remote_objects = {
      resource_groups = {
        local = {
          catalog = {
            name     = "rg-api-center"
            location = "westeurope"
            tags     = { owner = "resource-group", cost_center = "platform" }
          }
        }
      }
    }
    settings = {
      name           = "ai-api-center"
      resource_group = { key = "catalog" }
      tags           = { team = "gateway" }
    }
  }

  assert {
    condition = (
      azapi_resource.service[0].tags.scope == "global" &&
      azapi_resource.service[0].tags.owner == "resource-group" &&
      azapi_resource.service[0].tags.cost_center == "platform" &&
      azapi_resource.service[0].tags.team == "gateway" &&
      azapi_resource.service[0].tags.module == "api_center"
    )
    error_message = "With base_tags enabled, tags must merge global, resource group, module and settings tags in increasing precedence."
  }
}

run "service_tags_do_not_inherit_when_disabled" {
  command = plan
  module {
    source = "../modules/integration/api_center"
  }

  variables {
    base_tags = false
    global_settings = {
      passthrough    = true
      random_length  = 0
      default_region = "region1"
      regions        = { region1 = "westeurope" }
      tags           = { scope = "global" }
    }
    client_config = { landingzone_key = "local", subscription_id = "00000000-0000-0000-0000-000000000000" }
    remote_objects = {
      resource_groups = {
        local = {
          catalog = {
            name     = "rg-api-center"
            location = "westeurope"
            tags     = { cost_center = "platform" }
          }
        }
      }
    }
    settings = {
      name           = "ai-api-center"
      resource_group = { key = "catalog" }
      tags           = { team = "gateway" }
    }
  }

  assert {
    condition = (
      !contains(keys(azapi_resource.service[0].tags), "scope") &&
      !contains(keys(azapi_resource.service[0].tags), "cost_center") &&
      azapi_resource.service[0].tags.team == "gateway"
    )
    error_message = "Without base_tags, only module and settings tags may be applied."
  }
}
