# Application Insights Smart Detection Rule Module

Manages an `azurerm_application_insights_smart_detection_rule`. Smart detection rules already exist on every component, so this resource configures an existing rule.

## Usage

```hcl
module "smart_detection_rule" {
  source = "./modules/app_insights/smart_detection_rule"

  global_settings = var.global_settings
  client_config   = var.client_config
  settings        = var.smart_detection_rule_settings

  remote_objects = {
    application_insights = var.application_insights
  }
}
```

### Settings

| Attribute | Required | Description |
| --- | --- | --- |
| `name` | Yes | Rule name, used verbatim (no azurecaf). One of `Slow page load time`, `Slow server response time`, `Potential memory leak detected`, `Potential security issue detected`, `Long dependency duration`, `Degradation in server response time`, `Degradation in dependency duration`, `Degradation in trace severity ratio`, `Abnormal rise in exception volume`, `Abnormal rise in daily data volume`. |
| `enabled` | No | Provider default `true`. |
| `send_emails_to_subscription_owners` | No | Provider default `true`. |
| `additional_email_recipients` | No | Set of email addresses. |
| `application_insights_id` / `application_insights = { key, lz_key }` / `application_insights_key` | One of | Parent component, resolved in that order of precedence; a missing parent fails the plan with a precondition message. |
| `timeouts` | No | `create`, `read`, `update`, `delete`. |

The name is a fixed Azure enum, so CAF naming is intentionally not applied.

```hcl
settings = {
  name                 = "Slow page load time"
  application_insights = { key = "appi1" }
  enabled              = true
}
```

### Outputs

`id`.

## Examples and tests

- Example: `examples/app_insights/104-analytics-and-keys`.
- Contract tests (plan only, mocked providers), from the repository root:

```bash
terraform -chdir=./examples init -backend=false -test-directory=tests/unit/app_insights/smart_detection_rule
terraform -chdir=./examples test -test-directory=tests/unit/app_insights/smart_detection_rule
```

- Shared runner:

```bash
terraform -chdir=./examples test -test-directory=./tests/mock \
  -var-file=./app_insights/104-analytics-and-keys/configuration.tfvars
```

The tests check parent resolution, the missing-parent precondition, the name enum validation, passthrough of every setting, omitted/null/explicit optional values and timeouts. Service-side acceptance of a rule name for a given component is not verified.
