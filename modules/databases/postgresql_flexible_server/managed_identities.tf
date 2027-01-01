#
# Managed identities from local, remote state, or direct IDs
#

locals {
  managed_direct_identities = concat(
    try(var.settings.identity.identity_ids, []),
    try(var.settings.identity.managed_identity_ids, [])
  )

  managed_local_identities = flatten([
    for managed_identity_key in try(var.settings.identity.managed_identity_keys, []) : [
      var.remote_objects.managed_identities[var.client_config.landingzone_key][managed_identity_key].id
    ]
  ])

  managed_remote_identities = flatten([
    for lz_key, value in try(var.settings.identity.remote, {}) : [
      for managed_identity_key in try(value.managed_identity_keys, []) : [
        var.remote_objects.managed_identities[lz_key][managed_identity_key].id
      ]
    ]
  ])

  managed_identities = distinct(concat(
    local.managed_direct_identities,
    local.managed_local_identities,
    local.managed_remote_identities
  ))
}
