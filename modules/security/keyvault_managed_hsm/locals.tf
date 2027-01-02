locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags                = merge(var.base_tags ? try(var.global_settings.tags, {}) : {}, var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  location            = coalesce(var.location, try(var.resource_group.location, null))
  resource_group_name = coalesce(var.resource_group_name, try(var.resource_group.name, null))
  tenant_id           = coalesce(var.settings.tenant_id, try(var.client_config.tenant_id, null))
}
