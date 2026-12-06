# Application Insights Workbook Module

Deploys an `azurerm_application_insights_workbook` with optional managed identity.

## Usage

```hcl
module "workbook" {
  source = "./modules/app_insights/workbook"

  global_settings = var.global_settings
  client_config   = var.client_config
  resource_group  = var.resource_group
  settings        = var.workbook_settings
  base_tags       = true

  remote_objects = {
    managed_identities = var.managed_identities
  }
}
```

`resource_group` must provide `name` and `location`, which `location` and `resource_group_name` can override. `base_tags` merges global and resource group tags with `settings.tags`.

### Settings

| Attribute | Required | Description |
| --- | --- | --- |
| `name` | Yes | Must be a lowercase GUID. Used verbatim: the provider requires a GUID, so azurecaf is not applied. |
| `display_name` | Yes | Display name. |
| `data_json` | Yes | Valid JSON string with the workbook definition. |
| `source_id` | No | Lowercase resource ID or `azure monitor` (provider default). |
| `category` | No | Provider default `workbook`. |
| `description` | No | Description. |
| `storage_container_id` | No | Bring-your-own storage container. The provider requires `identity` when this is set. |
| `identity` | No | `type` (`SystemAssigned`, `UserAssigned`, `SystemAssigned, UserAssigned`), `managed_identity_keys` and `remote = { <lz_key> = { managed_identity_keys } }`, resolved from `remote_objects.managed_identities`. `identity_ids` is only sent for user-assigned types. |
| `tags` | No | Merged over the base tags. |
| `timeouts` | No | `create`, `read`, `update`, `delete`. |

```hcl
settings = {
  name               = "5b4a1f30-6d0e-4f0a-9d8c-3a7e2b1c9f10"
  resource_group_key = "rg1"
  display_name       = "Example workbook"
  data_json          = <<-JSON
    { "version": "Notebook/1.0", "items": [] }
  JSON
}
```

### Outputs

`id` and `identity`.

## Examples and tests

- Example: `examples/app_insights/105-workbooks`.
- Contract tests (plan only, mocked providers), from the repository root:

```bash
terraform -chdir=./examples init -backend=false -test-directory=tests/unit/app_insights/workbook
terraform -chdir=./examples test -test-directory=tests/unit/app_insights/workbook
```

- Shared runner:

```bash
terraform -chdir=./examples test -test-directory=./tests/mock \
  -var-file=./app_insights/105-workbooks/configuration.tfvars
```

The tests check setting passthrough, omitted/null optional values, location and resource group resolution, tag merging, identity resolution (local and remote keys), timeouts and each validation. Service-side behavior (GUID uniqueness, storage permissions for the identity) is not verified.
