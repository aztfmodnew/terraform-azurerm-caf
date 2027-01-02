resource "azurecaf_name" "alb" {
  name          = var.settings.name
  resource_type = "azurerm_application_load_balancer"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "frontend" {
  for_each      = var.settings.frontends
  name          = each.value.name
  resource_type = "azurerm_application_load_balancer_frontend"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "subnet_association" {
  for_each      = var.settings.subnet_associations
  name          = each.value.name
  resource_type = "azurerm_application_load_balancer_subnet_association"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "security_policy" {
  for_each      = var.settings.security_policies
  name          = each.value.name
  resource_type = "azurerm_application_load_balancer_security_policy"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
