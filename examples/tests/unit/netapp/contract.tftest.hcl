mock_provider "azurerm" {}
mock_provider "azurecaf" {}

variables {
  global_settings = {
    prefixes      = ["caf"]
    random_length = 3
    passthrough   = false
    use_slug      = true
    tags = {
      environment = "test"
    }
  }
  client_config = {
    landingzone_key = "local"
  }
  location            = "westeurope"
  resource_group_name = "rg-sap-netapp-test"
  base_tags = {
    workload = "sap"
  }
  vnets = {
    local = {
      spoke_sap = {
        subnets = {
          sap_netapp = {
            id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sap-netapp-test/providers/Microsoft.Network/virtualNetworks/vnet-sap/subnets/snet-sap-netapp"
          }
        }
      }
    }
  }
  managed_identities = {
    local = {
      anf_uami = {
        id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sap-netapp-test/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-anf"
      }
    }
  }
}

run "backward_compatible_minimal_nfs_account" {
  command = plan

  module {
    source = "../modules/netapp"
  }

  variables {
    settings = {
      name = "sap-legacy"
      pools = {
        hana_pool = {
          name          = "hana-premium"
          service_level = "Premium"
          size_in_tb    = 4
          volumes = {
            hana_data = {
              name                = "hana-data"
              volume_path         = "hana-data"
              vnet_key            = "spoke_sap"
              subnet_key          = "sap_netapp"
              protocols           = ["NFSv4.1"]
              storage_quota_in_gb = "1024"
            }
          }
        }
      }
    }
  }

  assert {
    condition     = azurerm_netapp_account.account.location == "westeurope"
    error_message = "Legacy minimal NetApp configuration must continue to plan cleanly."
  }
}

run "modern_sap_hana_netapp_azurerm_5_16_features" {
  command = plan

  module {
    source = "../modules/netapp"
  }

  variables {
    settings = {
      name = "sap-hana-prod"
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["anf_uami"]
      }
      pools = {
        hana_pool = {
          name                = "hana-premium"
          service_level       = "Premium"
          size_in_tb          = 4
          qos_type            = "Manual"
          encryption_type     = "Double"
          cool_access_enabled = false
          volumes = {
            hana_data = {
              name                       = "hana-data"
              volume_path                = "hana-data"
              vnet_key                   = "spoke_sap"
              subnet_key                 = "sap_netapp"
              protocols                  = ["NFSv4.1"]
              storage_quota_in_gb        = 1024
              zone                       = "1"
              network_features           = "Standard"
              security_style             = "unix"
              throughput_in_mibps        = 256
              snapshot_directory_visible = false
              large_volume_enabled       = false
              data_protection_advanced_ransomware = {
                protection_enabled = true
              }
            }
          }
        }
      }
    }
  }

  assert {
    condition     = length(azurerm_netapp_account.account.identity[0].identity_ids) == 1
    error_message = "Expected resolved UserAssigned managed identity ID on NetApp account."
  }

  assert {
    condition     = azurerm_netapp_account.account.identity[0].type == "UserAssigned"
    error_message = "Expected UserAssigned identity type on NetApp account."
  }
}

run "modern_netapp_volume_azurerm_5_16_attributes" {
  command = plan

  module {
    source = "../modules/netapp/volume"
  }

  variables {
    account_name  = "ana-sap-hana"
    pool_name     = "anp-hana-premium"
    service_level = "Premium"
    subnet_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sap-netapp-test/providers/Microsoft.Network/virtualNetworks/vnet-sap/subnets/snet-sap-netapp"
    tags = {
      workload = "sap"
    }
    settings = {
      name                       = "hana-data"
      volume_path                = "hana-data"
      protocols                  = ["NFSv4.1"]
      storage_quota_in_gb        = 1024
      zone                       = "1"
      network_features           = "Standard"
      security_style             = "unix"
      throughput_in_mibps        = 256
      snapshot_directory_visible = false
      large_volume_enabled       = false
      data_protection_advanced_ransomware = {
        protection_enabled = true
      }
    }
  }

  assert {
    condition     = azurerm_netapp_volume.volume.zone == "1"
    error_message = "Expected Availability Zone 1 on NetApp volume."
  }

  assert {
    condition     = azurerm_netapp_volume.volume.network_features == "Standard"
    error_message = "Expected Standard network_features on NetApp volume."
  }

  assert {
    condition     = azurerm_netapp_volume.volume.throughput_in_mibps == 256
    error_message = "Expected throughput_in_mibps = 256 on NetApp volume."
  }

  assert {
    condition     = azurerm_netapp_volume.volume.data_protection_advanced_ransomware[0].protection_enabled == true
    error_message = "Expected Advanced Ransomware Protection enabled on NetApp volume."
  }
}
