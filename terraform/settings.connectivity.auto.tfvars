/*
--- Connectivity - Hub and Spoke Virtual Network ---
You can use this section to customize the hub virtual networking that will be deployed.
*/
connectivity_type = "hub_and_spoke_vnet"

connectivity_resource_groups = {
  ddos = {
    name     = "$${ddos_resource_group_name}"
    location = "$${starter_location_01}"
    settings = {
      enabled = "$${ddos_protection_plan_enabled}"
    }
  }
  vnet_primary = {
    name     = "$${connectivity_hub_primary_resource_group_name}"
    location = "$${starter_location_01}"
    settings = {
      enabled = true
    }
  }
  vnet_secondary = {
    name     = "$${connectivity_hub_secondary_resource_group_name}"
    location = "$${starter_location_02}"
    settings = {
      enabled = true
    }
  }
  dns = {
    name     = "$${dns_resource_group_name}"
    location = "$${starter_location_01}"
    settings = {
      enabled = "$${primary_private_dns_zones_enabled}"
    }
  }
}

hub_and_spoke_networks_settings = {
  enabled_resources = {
    ddos_protection_plan = "$${ddos_protection_plan_enabled}"
  }
  ddos_protection_plan = {
    name                = "$${ddos_protection_plan_name}"
    resource_group_name = "$${ddos_resource_group_name}"
    location            = "$${starter_location_01}"
  }
}

hub_virtual_networks = {
  primary = {
    location          = "$${starter_location_01}"
    default_parent_id = "$${primary_connectivity_resource_group_id}"
    enabled_resources = {
      firewall                              = "$${primary_firewall_enabled}"
      bastion                               = "$${primary_bastion_enabled}"
      virtual_network_gateway_express_route = "$${primary_virtual_network_gateway_express_route_enabled}"
      virtual_network_gateway_vpn           = "$${primary_virtual_network_gateway_vpn_enabled}"
      private_dns_zones                     = "$${primary_private_dns_zones_enabled}"
      private_dns_resolver                  = "$${primary_private_dns_resolver_enabled}"
    }
    hub_virtual_network = {
      name                          = "$${primary_virtual_network_name}"
      address_space                 = ["$${primary_hub_virtual_network_address_space}"]
      routing_address_space         = ["$${primary_hub_address_space}"]
      route_table_name_firewall     = "$${primary_route_table_firewall_name}"
      route_table_name_user_subnets = "$${primary_route_table_user_subnets_name}"
      subnets                       = {}
    }
    firewall = {
      subnet_address_prefix            = "$${primary_firewall_subnet_address_prefix}"
      management_subnet_address_prefix = "$${primary_firewall_management_subnet_address_prefix}"
      name                             = "$${primary_firewall_name}"
      sku_tier                         = "$${primary_firewall_sku_tier}"
      default_ip_configuration = {
        public_ip_config = {
          name = "$${primary_firewall_public_ip_name}"
        }
      }
      management_ip_enabled = "$${primary_firewall_management_ip_enabled}"
      management_ip_configuration = {
        public_ip_config = {
          name = "$${primary_firewall_management_public_ip_name}"
        }
      }
    }
    firewall_policy = {
      name = "$${primary_firewall_policy_name}"
      sku  = "$${primary_firewall_sku_tier}"
    }
    virtual_network_gateways = {
      subnet_address_prefix = "$${primary_gateway_subnet_address_prefix}"
      express_route = {
        name                                  = "$${primary_virtual_network_gateway_express_route_name}"
        hosted_on_behalf_of_public_ip_enabled = "$${primary_virtual_network_gateway_express_route_hobo_public_ip_enabled}"
        ip_configurations = {
          default = {
            # name = "vnetGatewayConfigdefault"  # For backwards compatibility with previous naming, uncomment this line
            public_ip = {
              name = "$${primary_virtual_network_gateway_express_route_public_ip_name}"
            }
          }
        }
      }
      vpn = {
        name = "$${primary_virtual_network_gateway_vpn_name}"
        ip_configurations = {
          active_active_1 = {
            # name = "vnetGatewayConfigactive_active_1" # For backwards compatibility with previous naming, uncomment this line
            public_ip = {
              name = "$${primary_virtual_network_gateway_vpn_public_ip_name_1}"
            }
          }
          active_active_2 = {
            # name = "vnetGatewayConfigactive_active_2"  # For backwards compatibility with previous naming, uncomment this line
            public_ip = {
              name = "$${primary_virtual_network_gateway_vpn_public_ip_name_2}"
            }
          }
        }
      }
    }
    private_dns_zones = {
      parent_id = "$${dns_resource_group_id}"
          # Private Link Excluded DNS zones
    private_link_excluded_zones = [
        "privatelink.cognitiveservices.azure.com",
        "privatelink.openai.azure.com",
        "privatelink.services.ai.azure.com",
        "privatelink.azure-api.net",
        "privatelink.guestconfiguration.azure.com",
        "privatelink.his.arc.azure.com",
        "privatelink.dp.kubernetesconfiguration.azure.com",
        "privatelink.attest.azure.net",
        "privatelink.azure-automation.net",
        "privatelink.wvd.microsoft.com",
        "privatelink-global.wvd.microsoft.com",
        "privatelink.batch.azure.com",
        "privatelink.directline.botframework.com",
        "privatelink.token.botframework.com",
        "privatelink.{regionName}.azurecontainerapps.io",
        "privatelink.analytics.cosmos.azure.com",
        "privatelink.cassandra.cosmos.azure.com",
        "privatelink.gremlin.cosmos.azure.com",
        "privatelink.mongo.cosmos.azure.com",
        "privatelink.mongocluster.cosmos.azure.com",
        "privatelink.postgres.cosmos.azure.com",
        "privatelink.documents.azure.com",
        "privatelink.table.cosmos.azure.com",
        "privatelink.{regionName}.kusto.windows.net",
        "privatelink.datafactory.azure.net",
        "privatelink.adf.azure.com",
        "privatelink.dfs.core.windows.net",
        "privatelink.azuredatabricks.net",
        "privatelink.digitaltwins.azure.net",
        "privatelink.ts.eventgrid.azure.net",
        "privatelink.fabric.microsoft.com",
        "privatelink.afs.azure.net",
        "privatelink.grafana.azure.com",
        "privatelink.azurehdinsight.net",
        "privatelink.azurehealthcareapis.com",
        "privatelink.dicom.azurehealthcareapis.com",
        "privatelink.azureiotcentral.com",
        "privatelink.azure-devices.net",
        "privatelink.azure-devices-provisioning.net",
        "privatelink.api.adu.microsoft.com",
        "privatelink.managedhsm.azure.net",
        "privatelink.{regionName}.prometheus.monitor.azure.com",
        "privatelink.redis.azure.net",
        "privatelink.mariadb.database.azure.com",
        "privatelink.media.azure.net",
        "privatelink.prod.migration.windowsazure.com",
        "privatelink.api.azureml.ms",
        "privatelink.notebooks.azure.net",
        "privatelink.mysql.database.azure.com",
        "privatelink.postgres.database.azure.com",
        "privatelink.pbidedicated.windows.net",
        "privatelink.tip1.powerquery.microsoft.com",
        "privatelink.analysis.windows.net",
        "privatelink.purview.azure.com",
        "privatelink.purview-service.microsoft.com",
        "privatelink.purviewstudio.azure.com",
        "privatelink.redis.cache.windows.net",
        "privatelink.redisenterprise.cache.azure.net",
        "privatelink.search.windows.net",
        "privatelink.service.signalr.net",
        "privatelink.siterecovery.windowsazure.com",
        "privatelink.database.windows.net",
        "privatelink.azurestaticapps.net",
        "privatelink.file.core.windows.net",
        "privatelink.azuresynapse.net",
        "privatelink.dev.azuresynapse.net",
        "privatelink.sql.azuresynapse.net",
        "privatelink.webpubsub.azure.com"
      ]
      private_link_private_dns_zones_regex_filter = {
        enabled = false
      }
      auto_registration_zone_enabled = "$${primary_private_dns_auto_registration_zone_enabled}"
      auto_registration_zone_name    = "$${primary_auto_registration_zone_name}"
    }
    private_dns_resolver = {
      subnet_address_prefix = "$${primary_private_dns_resolver_subnet_address_prefix}"
      name                  = "$${primary_private_dns_resolver_name}"
    }
    bastion = {
      subnet_address_prefix = "$${primary_bastion_subnet_address_prefix}"
      name                  = "$${primary_bastion_host_name}"
      bastion_public_ip = {
        name = "$${primary_bastion_host_public_ip_name}"
      }
    }
  }
  secondary = {
    location          = "$${starter_location_02}"
    default_parent_id = "$${secondary_connectivity_resource_group_id}"
    enabled_resources = {
      firewall                              = "$${secondary_firewall_enabled}"
      bastion                               = "$${secondary_bastion_enabled}"
      virtual_network_gateway_express_route = "$${secondary_virtual_network_gateway_express_route_enabled}"
      virtual_network_gateway_vpn           = "$${secondary_virtual_network_gateway_vpn_enabled}"
      private_dns_zones                     = "$${secondary_private_dns_zones_enabled}"
      private_dns_resolver                  = "$${secondary_private_dns_resolver_enabled}"
    }
    hub_virtual_network = {
      name                          = "$${secondary_virtual_network_name}"
      address_space                 = ["$${secondary_hub_virtual_network_address_space}"]
      routing_address_space         = ["$${secondary_hub_address_space}"]
      route_table_name_firewall     = "$${secondary_route_table_firewall_name}"
      route_table_name_user_subnets = "$${secondary_route_table_user_subnets_name}"
      subnets                       = {}
    }
    firewall = {
      subnet_address_prefix            = "$${secondary_firewall_subnet_address_prefix}"
      management_subnet_address_prefix = "$${secondary_firewall_management_subnet_address_prefix}"
      name                             = "$${secondary_firewall_name}"
      sku_tier                         = "$${secondary_firewall_sku_tier}"
      default_ip_configuration = {
        public_ip_config = {
          name = "$${secondary_firewall_public_ip_name}"
        }
      }
      management_ip_enabled = "$${secondary_firewall_management_ip_enabled}"
      management_ip_configuration = {
        public_ip_config = {
          name = "$${secondary_firewall_management_public_ip_name}"
        }
      }
    }
    firewall_policy = {
      name = "$${secondary_firewall_policy_name}"
      sku  = "$${secondary_firewall_sku_tier}"
    }
    virtual_network_gateways = {
      subnet_address_prefix = "$${secondary_gateway_subnet_address_prefix}"
      express_route = {
        name                                  = "$${secondary_virtual_network_gateway_express_route_name}"
        hosted_on_behalf_of_public_ip_enabled = "$${secondary_virtual_network_gateway_express_route_hobo_public_ip_enabled}"
        ip_configurations = {
          default = {
            public_ip = {
              name = "$${secondary_virtual_network_gateway_express_route_public_ip_name}"
            }
          }
        }
      }
      vpn = {
        name = "$${secondary_virtual_network_gateway_vpn_name}"
        ip_configurations = {
          active_active_1 = {
            public_ip = {
              name = "$${secondary_virtual_network_gateway_vpn_public_ip_name_1}"
            }
          }
          active_active_2 = {
            public_ip = {
              name = "$${secondary_virtual_network_gateway_vpn_public_ip_name_2}"
            }
          }
        }
      }
    }
    private_dns_zones = {
      parent_id = "$${dns_resource_group_id}"
          # Private Link Excluded DNS zones
    private_link_excluded_zones = [
        "privatelink.cognitiveservices.azure.com",
        "privatelink.openai.azure.com",
        "privatelink.services.ai.azure.com",
        "privatelink.azure-api.net",
        "privatelink.guestconfiguration.azure.com",
        "privatelink.his.arc.azure.com",
        "privatelink.dp.kubernetesconfiguration.azure.com",
        "privatelink.attest.azure.net",
        "privatelink.azure-automation.net",
        "privatelink.wvd.microsoft.com",
        "privatelink-global.wvd.microsoft.com",
        "privatelink.batch.azure.com",
        "privatelink.directline.botframework.com",
        "privatelink.token.botframework.com",
        "privatelink.{regionName}.azurecontainerapps.io",
        "privatelink.analytics.cosmos.azure.com",
        "privatelink.cassandra.cosmos.azure.com",
        "privatelink.gremlin.cosmos.azure.com",
        "privatelink.mongo.cosmos.azure.com",
        "privatelink.mongocluster.cosmos.azure.com",
        "privatelink.postgres.cosmos.azure.com",
        "privatelink.documents.azure.com",
        "privatelink.table.cosmos.azure.com",
        "privatelink.{regionName}.kusto.windows.net",
        "privatelink.datafactory.azure.net",
        "privatelink.adf.azure.com",
        "privatelink.dfs.core.windows.net",
        "privatelink.azuredatabricks.net",
        "privatelink.digitaltwins.azure.net",
        "privatelink.ts.eventgrid.azure.net",
        "privatelink.fabric.microsoft.com",
        "privatelink.afs.azure.net",
        "privatelink.grafana.azure.com",
        "privatelink.azurehdinsight.net",
        "privatelink.azurehealthcareapis.com",
        "privatelink.dicom.azurehealthcareapis.com",
        "privatelink.azureiotcentral.com",
        "privatelink.azure-devices.net",
        "privatelink.azure-devices-provisioning.net",
        "privatelink.api.adu.microsoft.com",
        "privatelink.managedhsm.azure.net",
        "privatelink.{regionName}.prometheus.monitor.azure.com",
        "privatelink.redis.azure.net",
        "privatelink.mariadb.database.azure.com",
        "privatelink.media.azure.net",
        "privatelink.prod.migration.windowsazure.com",
        "privatelink.api.azureml.ms",
        "privatelink.notebooks.azure.net",
        "privatelink.mysql.database.azure.com",
        "privatelink.postgres.database.azure.com",
        "privatelink.pbidedicated.windows.net",
        "privatelink.tip1.powerquery.microsoft.com",
        "privatelink.analysis.windows.net",
        "privatelink.purview.azure.com",
        "privatelink.purview-service.microsoft.com",
        "privatelink.purviewstudio.azure.com",
        "privatelink.redis.cache.windows.net",
        "privatelink.redisenterprise.cache.azure.net",
        "privatelink.search.windows.net",
        "privatelink.service.signalr.net",
        "privatelink.siterecovery.windowsazure.com",
        "privatelink.database.windows.net",
        "privatelink.azurestaticapps.net",
        "privatelink.file.core.windows.net",
        "privatelink.azuresynapse.net",
        "privatelink.dev.azuresynapse.net",
        "privatelink.sql.azuresynapse.net",
        "privatelink.webpubsub.azure.com"
      ]
      private_link_private_dns_zones_regex_filter = {
        enabled = true
      }
      auto_registration_zone_enabled = "$${secondary_private_dns_auto_registration_zone_enabled}"
      auto_registration_zone_name    = "$${secondary_auto_registration_zone_name}"
    }
    private_dns_resolver = {
      subnet_address_prefix = "$${secondary_private_dns_resolver_subnet_address_prefix}"
      name                  = "$${secondary_private_dns_resolver_name}"
    }
    bastion = {
      subnet_address_prefix = "$${secondary_bastion_subnet_address_prefix}"
      name                  = "$${secondary_bastion_host_name}"
      bastion_public_ip = {
        name = "$${secondary_bastion_host_public_ip_name}"
      }
    }
  }
}
