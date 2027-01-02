locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags                = merge(var.base_tags ? try(var.global_settings.tags, {}) : {}, var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  resource_group_name = coalesce(var.resource_group_name, try(var.resource_group.name, null))

  sender_usernames_flat = {
    for item in flatten([
      for d_key, d_val in var.settings.domains : [
        for s_key, s_val in d_val.sender_usernames : {
          key          = "${d_key}_${s_key}"
          domain_key   = d_key
          name         = s_val.name
          display_name = s_val.display_name
        }
      ]
    ]) : item.key => item
  }
}
