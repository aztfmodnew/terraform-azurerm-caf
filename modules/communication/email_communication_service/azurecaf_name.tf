resource "azurecaf_name" "ecs" {
  name          = var.settings.name
  resource_type = "azurerm_email_communication_service"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "sender_username" {
  for_each = {
    for item in flatten([
      for d_key, d_val in var.settings.domains : [
        for s_key, s_val in d_val.sender_usernames : {
          key  = "${d_key}_${s_key}"
          name = s_val.name
        }
      ]
    ]) : item.key => item
  }
  name          = each.value.name
  resource_type = "azurerm_email_communication_service_domain_sender_username"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
