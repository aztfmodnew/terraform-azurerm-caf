locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }

  # The provider adds the hidden-link tag on create/update and keeps it in the refreshed state
  # (unlike the standard web test), so it must be declared to avoid a permanent tags diff.
  tags = merge(var.base_tags, local.module_tag, try(var.settings.tags, null), { "hidden-link:${var.application_insights_id}" = "Resource" })
}