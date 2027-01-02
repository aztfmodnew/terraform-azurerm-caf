locals {
  managed_local_identities = flatten([
    for managed_identity_key in coalesce(try(var.settings.identity.managed_identity_keys, null), []) : [
      var.remote_objects.managed_identities[try(var.client_config.landingzone_key, null)][managed_identity_key].id
    ]
  ])

  managed_remote_identities = flatten([
    for key, value in coalesce(try(var.settings.identity.remote, null), {}) : [
      for managed_identity_key in coalesce(try(value.managed_identity_keys, null), []) : [
        var.remote_objects.managed_identities[key][managed_identity_key].id
      ]
    ]
  ])

  provided_identities = coalesce(try(var.settings.identity.identity_ids, null), [])

  managed_identities = distinct(concat(
    local.managed_local_identities,
    local.managed_remote_identities,
    local.provided_identities
  ))
}
