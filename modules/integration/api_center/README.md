# Azure API Center

Composes an Azure API Center service and the complete catalog hierarchy with
AzAPI 2.14.0:

1. service
2. workspace (including `default`)
3. environment and API
4. API version and definition
5. API deployment
6. optional service metadata schema

AzureRM 5.14 has no API Center resources, so this module deliberately uses
AzAPI. Every resource and the `importSpecification` action use the stable ARM
API version **`2024-03-01`**. The 2024-06-01 preview only adds API sources and
soft-delete restore behavior; neither is required for this registration
contract, so preview APIs are rejected rather than silently introduced.

## Exact resource types

| ARM resource | API version |
| --- | --- |
| `Microsoft.ApiCenter/services` | `2024-03-01` |
| `Microsoft.ApiCenter/services/workspaces` | `2024-03-01` |
| `Microsoft.ApiCenter/services/workspaces/environments` | `2024-03-01` |
| `Microsoft.ApiCenter/services/workspaces/apis` | `2024-03-01` |
| `Microsoft.ApiCenter/services/workspaces/apis/versions` | `2024-03-01` |
| `Microsoft.ApiCenter/services/workspaces/apis/versions/definitions` | `2024-03-01` |
| `Microsoft.ApiCenter/services/workspaces/apis/deployments` | `2024-03-01` |
| `Microsoft.ApiCenter/services/metadataSchemas` | `2024-03-01` |

The schema was checked against the official Azure REST API specifications.
`examples/tests/schema/api_center_schema_test.py` repeats the resource-path,
writable-body, enum, identity, and source-literal checks.
`examples/tests/schema/api_center_arm/main.tf` additionally runs AzAPI 2.14
embedded ARM schema validation with a real provider plan and no refresh/apply.

## Usage

```hcl
integration = {
  api_center = {
    catalog = {
      name           = "ai-catalog"
      resource_group = { key = "integration" }

      workspaces = {
        default = {
          create = false
          name   = "default"
          title  = "Default"
          environments = {
            production = {
              name  = "production"
              title = "Production"
              kind  = "production"
            }
          }
          apis = {
            ai = {
              name  = "ai"
              title = "AI API"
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
                      specification = {
                        value = "{\"openapi\":\"3.0.0\",\"info\":{\"title\":\"AI\",\"version\":\"1\"},\"paths\":{}}"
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
  }
}
```

## Reference modes

- workspace `create = false`: read an existing workspace by its literal `name`,
  without CAF prefixes/random suffixes or independent create/delete ownership.
  API Center supports a [single default workspace](https://learn.microsoft.com/azure/api-center/quickstart-bicep);
  use `name = "default"` for this service-owned child, including when creating
  the service in the same apply. The lookup depends on the selected service ID.
  `title` remains required by the existing input contract but, like
  `description`, is not applied in read mode; only `timeouts.read` is used.
  Workspace outputs return the actual ID/name/properties, and all children
  retain their nested business keys under that workspace.
- Omitted or null workspace `create` retains the legacy `true` default, CAF
  naming, and `azapi_resource.workspaces[key]` / `azurecaf_name.workspaces[key]`
  addresses. This path does not bypass Azure's singleton limit: a second
  workspace is rejected. Merely naming an owned resource `default` also fails
  AzAPI's existing-resource check. No automatic migration is performed.
  **Do not switch an already managed workspace to read mode without a reviewed
  state migration**: doing so removes its managed resource and naming instances
  from configuration and would propose deleting the workspace. New/read-mode
  configurations instead add `data.azapi_resource.workspaces[key]`, which does
  not delete the workspace on destroy. Existing valid state is unchanged when
  the new option is omitted.
- `resource_group`: direct `name`, local `key`, or remote `key` + `lz_key`.
- `service`: direct `service_id`/`service.id`, or remote `service.key` +
  `lz_key`. When a direct service ID is computed during apply, set
  `create_service = false` explicitly so resource counts remain plan-known.
- deployment `environment`: direct `environment_id`/`environment.id`, or a
  local workspace environment key.
- deployment `definition`: direct `definition_id`/`definition.id`, or local
  `api version key` + `definition key`.
- Full ARM deployment references are normalized to the API Center-relative
  form required by the stable deployment API, beginning with `/workspaces/`.
  Relative inputs with or without the leading slash are accepted and emitted
  with one leading slash. This corrects previously invalid deployment payloads
  without changing resource addresses or runtime URL selection.
- identity: direct `identity_ids`, local `managed_identity_keys`, or remote
  `managed_identities` with `key` and `lz_key`.
- deployment `server`: explicit `runtime_uris`, or
  `api_management = { key = "gateway", path = "ai" }` to append an API path to
  the gateway's actual `gateway_url`. The CAF root passes its existing combined
  `api_management` objects; direct module callers supply
  `remote_objects.api_management[lz_key][key].gateway_url`. An omitted `lz_key`
  selects the current landing zone; an omitted/empty path selects the gateway
  base URL. Remote/data-source reference objects must include `gateway_url`;
  IDs or names alone do not supply a runtime URL. Leading/trailing path slashes
  are normalized. Explicit
  `runtime_uris` always take precedence, including an empty list, allowing
  custom hostnames without resolving a gateway reference.

## Identity

The stable service schema supports `SystemAssigned`, `UserAssigned`, and
`SystemAssigned,UserAssigned`. A user-assigned identity requires one or more
resolved identity resource IDs. Identity principals are returned as
non-sensitive metadata.

## Inputs

| Input | Description |
| --- | --- |
| `global_settings` | CAF naming, regions, and global tags. |
| `client_config` | Landing-zone key and subscription ID. |
| `settings` | Service, identity, workspace, catalog, deployment, and timeout maps. |
| `remote_objects` | Resource groups, existing API Centers, managed identities, and APIM gateways. |
| `base_tags` | When true, inherits global and resource group tags; settings tags override resource group tags, which override global tags. |

All resources accept a `timeouts` object with optional `create`, `read`,
`update`, and `delete` duration strings. Specification import accepts its own
`specification.timeouts`.

## Outputs

Outputs expose the service and all child IDs/names plus service identity
metadata. No key, token, subscription credential, OpenAPI secret, or APIM
subscription key is emitted.
Deployment outputs also include `runtime_uris`, the configured URLs sent to
API Center (available at plan time when the gateway URL is known).

## Integration notes

- The Microsoft.ApiCenter 2024-03-01 service schema has no
  `publicNetworkAccess`, private endpoint, or diagnostic settings payload.
- Azure Monitor/private-link integration is therefore not generated by this
  module. Root deployments can target the service through the generic RBAC
  `api_centers` scope resource key; direct consumers can use its returned ID.
- Names use the native `azurerm_api_center*` azurecaf resource definitions
  (requires `aztfmodnew/azurecaf` >= 4.1.0) and the module adds ARM name checks
  during service planning.
- `2024-06-01-preview` API source discovery is intentionally out of scope.

## Example

See
[`examples/apim/500-ai-gateway-api-center-access-contract`](../../../examples/apim/500-ai-gateway-api-center-access-contract).
The composed gateway URL is demonstrated in
[`examples/ai_gateway/100-core`](../../../examples/ai_gateway/100-core).

## Focused validation

From the repository root:

```bash
terraform -chdir=examples test -test-directory=tests/unit/integration/api_center -no-color
terraform -chdir=examples test -test-directory=tests/unit/ai_gateway/core -var-file=ai_gateway/100-core/configuration.tfvars -no-color
```

These plan-only mock contracts cover catalog registration, generated runtime
URLs with randomized CAF names, remote gateways, explicit URL precedence,
existing workspace lookups, and unchanged legacy create-mode naming.
They do not prove Azure deployment or private data-plane connectivity.
