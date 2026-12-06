# Application Insights API Key Module

Deploys an `azurerm_application_insights_api_key`.

## Usage

```hcl
module "api_key" {
  source = "./modules/app_insights/api_key"

  global_settings = var.global_settings
  client_config   = var.client_config
  settings        = var.api_key_settings

  remote_objects = {
    application_insights = var.application_insights
  }
}
```

### Settings

| Attribute | Required | Description |
| --- | --- | --- |
| `name` | Yes | Key name. Processed by azurecaf (`azurerm_application_insights_api_key`) unless `name_override` is set. |
| `name_override` | No | Exact name, passed through azurecaf unchanged. |
| `read_permissions` | No | Set of `agentconfig`, `aggregate`, `api`, `draft`, `extendqueries`, `search` (case sensitive). |
| `write_permissions` | No | Set containing `annotations`. |
| `application_insights_id` / `application_insights = { key, lz_key }` / `application_insights_key` | One of | Parent component, resolved in that order of precedence; a missing parent fails the plan with a precondition message. |
| `timeouts` | No | `create`, `read`, `delete` (the resource has no update). |

At least one read or write permission must be defined.

```hcl
settings = {
  name                 = "read-telemetry"
  application_insights = { key = "appi1" }
  read_permissions     = ["aggregate", "api", "draft", "extendqueries", "search"]
}
```

Azure expands `aggregate`, `api` and `search` to also include `draft` and
`extendqueries`. Because `read_permissions` forces a new key, declare the
expanded set (as above); otherwise every plan after the first apply wants to
replace the key (verified with a real deployment).

### Outputs and sensitive data

`id` and `api_key`. `api_key` is marked sensitive, and the root `azurerm_application_insights_api_key` output is sensitive too. The key value is stored in the Terraform state; protect the state accordingly.

## Examples and tests

- Example: `examples/app_insights/104-analytics-and-keys`.
- Contract tests (plan only, mocked providers), from the repository root:

```bash
terraform -chdir=./examples init -backend=false -test-directory=tests/unit/app_insights/api_key
terraform -chdir=./examples test -test-directory=tests/unit/app_insights/api_key
```

- Shared runner:

```bash
terraform -chdir=./examples test -test-directory=./tests/mock \
  -var-file=./app_insights/104-analytics-and-keys/configuration.tfvars
```

The tests check parent resolution, the missing-parent precondition, permission validations (including the at-least-one rule and case sensitivity), passthrough, naming inputs and timeouts. The generated name and the real key value are not verified.
