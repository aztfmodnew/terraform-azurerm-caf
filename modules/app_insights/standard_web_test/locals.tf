locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }

  # The provider adds and strips the hidden-link tag to the Application Insights component itself.
  tags = merge(var.base_tags, local.module_tag, try(var.settings.tags, null))

  # resource_group_id is the deprecated input; the group name is its fifth path segment.
  resource_group_name = coalesce(var.resource_group_name, try(split("/", var.resource_group_id)[4], null))
}
