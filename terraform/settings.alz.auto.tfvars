/*
--- Built-in Replacements ---
This file contains built-in replacements to avoid repeating the same hard-coded values.
Replacements are denoted by the dollar-dollar curly braces token (e.g. $${starter_location_01}). The following details each built-in replacements that you can use:
`starter_location_01`: This the primary an Azure location sourced from the `starter_locations` variable. This can be used to set the location of resources.
`starter_location_02` to `starter_location_##`: These are the secondary Azure locations sourced from the `starter_locations` variable. This can be used to set the location of resources.
`starter_location_01_short`: Short code for the primary Azure location. Defaults to the region geo_code, or short_name if no geo_code is available. Can be overridden via the starter_locations_short variable.
`starter_location_02_short` to `starter_location_##_short`: Short codes for the secondary Azure locations. Same behavior and override rules as starter_location_01_short.
`root_parent_management_group_id`: This is the id of the management group that the ALZ hierarchy will be nested under.
`subscription_id_identity`: The subscription ID of the subscription to deploy the identity resources to, sourced from the variable `subscription_ids`.
`subscription_id_connectivity`: The subscription ID of the subscription to deploy the connectivity resources to, sourced from the variable `subscription_ids`.
`subscription_id_management`: The subscription ID of the subscription to deploy the management resources to, sourced from the variable `subscription_ids`.
`subscription_id_security`: The subscription ID of the subscription to deploy the security resources to, sourced from the variable `subscription_ids`.
*/

/*
--- Starter Locations ---
You can define the Azure regions to use throughout the configuration.
The first location will be used as the primary location, the second as the secondary location, and so on.
*/
starter_locations = ["eastus2", "centralus"]

management_groups_enabled       = true
management_resources_enabled    = true
root_parent_management_group_id = "ee57fc9c-3064-4c71-a951-4a5062900eec"

subscription_ids = {
  management   = "292e98d0-28a0-4d0d-ae8d-2b8fbefeb7dc"
  connectivity = "966e2f0f-5151-433c-932f-6222c5cde2ba"
}

/*
--- Custom Replacements ---
You can define custom replacements to use throughout the configuration.
*/
custom_replacements = {
  /*
  --- Custom Name Replacements ---
  You can define custom names and other strings to use throughout the configuration.
  You can only use the built in replacements in this section.
  NOTE: You cannot refer to another custom name in this variable.
  */
  names = {
    # Defender email security contact
    defender_email_security_contact = "jaykroger@ilysium.io"

    # Resource provisioning global connectivity
    ddos_protection_plan_enabled = false

    # Resource provisioning primary connectivity
    primary_firewall_enabled                                             = false
    primary_firewall_sku_tier                                            = "Premium"
    primary_firewall_management_ip_enabled                               = false
    primary_virtual_network_gateway_express_route_enabled                = false
    primary_virtual_network_gateway_express_route_hobo_public_ip_enabled = false
    primary_virtual_network_gateway_vpn_enabled                          = false
    primary_private_dns_zones_enabled                                    = true
    primary_private_dns_auto_registration_zone_enabled                   = true
    primary_private_dns_resolver_enabled                                 = false
    primary_bastion_enabled                                              = false

    # Resource provisioning secondary connectivity
    secondary_firewall_enabled                                             = false
    secondary_firewall_sku_tier                                            = "Premium"
    secondary_firewall_management_ip_enabled                               = false
    secondary_virtual_network_gateway_express_route_enabled                = false
    secondary_virtual_network_gateway_express_route_hobo_public_ip_enabled = false
    secondary_virtual_network_gateway_vpn_enabled                          = false
    secondary_private_dns_zones_enabled                                    = true
    secondary_private_dns_auto_registration_zone_enabled                   = true
    secondary_private_dns_resolver_enabled                                 = false
    secondary_bastion_enabled                                              = false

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

    # Resource group names
    management_resource_group_name                 = "rg-management-$${starter_location_01}"
    connectivity_hub_primary_resource_group_name   = "rg-hub-$${starter_location_01}"
    connectivity_hub_secondary_resource_group_name = "rg-hub-$${starter_location_02}"
    dns_resource_group_name                        = "rg-hub-dns-$${starter_location_01}"
    ddos_resource_group_name                       = "rg-hub-ddos-$${starter_location_01}"
    asc_export_resource_group_name                 = "rg-asc-export-$${starter_location_01}"
    service_health_alerts_resource_group_name      = "rg-service-health-alerts-$${starter_location_01}"

    # Resource names management
    log_analytics_workspace_name            = "law-management-$${starter_location_01}"
    ddos_protection_plan_name               = "ddos-$${starter_location_01}"
    ama_user_assigned_managed_identity_name = "uami-management-ama-$${starter_location_01}"
    dcr_change_tracking_name                = "dcr-change-tracking"
    dcr_defender_sql_name                   = "dcr-defender-sql"
    dcr_vm_insights_name                    = "dcr-vm-insights"

    # Resource names primary connectivity
    primary_virtual_network_name                                 = "vnet-hub-$${starter_location_01}"
    primary_firewall_name                                        = "fw-hub-$${starter_location_01}"
    primary_firewall_policy_name                                 = "fwp-hub-$${starter_location_01}"
    primary_firewall_public_ip_name                              = "pip-fw-hub-$${starter_location_01}"
    primary_firewall_management_public_ip_name                   = "pip-fw-hub-mgmt-$${starter_location_01}"
    primary_route_table_firewall_name                            = "rt-hub-fw-$${starter_location_01}"
    primary_route_table_user_subnets_name                        = "rt-hub-std-$${starter_location_01}"
    primary_virtual_network_gateway_express_route_name           = "vgw-hub-er-$${starter_location_01}"
    primary_virtual_network_gateway_express_route_public_ip_name = "pip-vgw-hub-er-$${starter_location_01}"
    primary_virtual_network_gateway_vpn_name                     = "vgw-hub-vpn-$${starter_location_01}"
    primary_virtual_network_gateway_vpn_public_ip_name_1         = "pip-vgw-hub-vpn-$${starter_location_01}-001"
    primary_virtual_network_gateway_vpn_public_ip_name_2         = "pip-vgw-hub-vpn-$${starter_location_01}-002"
    primary_private_dns_resolver_name                            = "pdr-hub-dns-$${starter_location_01}"
    primary_bastion_host_name                                    = "bas-hub-$${starter_location_01}"
    primary_bastion_host_public_ip_name                          = "pip-bastion-hub-$${starter_location_01}"

    # Resource names secondary connectivity
    secondary_virtual_network_name                                 = "vnet-hub-$${starter_location_02}"
    secondary_firewall_name                                        = "fw-hub-$${starter_location_02}"
    secondary_firewall_policy_name                                 = "fwp-hub-$${starter_location_02}"
    secondary_firewall_public_ip_name                              = "pip-fw-hub-$${starter_location_02}"
    secondary_firewall_management_public_ip_name                   = "pip-fw-hub-mgmt-$${starter_location_02}"
    secondary_route_table_firewall_name                            = "rt-hub-fw-$${starter_location_02}"
    secondary_route_table_user_subnets_name                        = "rt-hub-std-$${starter_location_02}"
    secondary_virtual_network_gateway_express_route_name           = "vgw-hub-er-$${starter_location_02}"
    secondary_virtual_network_gateway_express_route_public_ip_name = "pip-vgw-hub-er-$${starter_location_02}"
    secondary_virtual_network_gateway_vpn_name                     = "vgw-hub-vpn-$${starter_location_02}"
    secondary_virtual_network_gateway_vpn_public_ip_name_1         = "pip-vgw-hub-vpn-$${starter_location_02}-001"
    secondary_virtual_network_gateway_vpn_public_ip_name_2         = "pip-vgw-hub-vpn-$${starter_location_02}-002"
    secondary_private_dns_resolver_name                            = "pdr-hub-dns-$${starter_location_02}"
    secondary_bastion_host_name                                    = "bas-hub-$${starter_location_02}"
    secondary_bastion_host_public_ip_name                          = "pip-bastion-hub-$${starter_location_02}"

    # Private DNS Zones primary
    primary_auto_registration_zone_name = "$${starter_location_01}.azure.ilysium.cloud"

    # Private DNS Zones secondary
    secondary_auto_registration_zone_name = "$${starter_location_02}.azure.ilysium.cloud"

    # IP Ranges Primary
    # Regional Address Space: 10.80.0.0/16
    primary_hub_address_space                          = "10.80.0.0/16"
    primary_hub_virtual_network_address_space          = "10.80.0.0/22"
    primary_firewall_subnet_address_prefix             = "10.80.0.0/26"
    primary_firewall_management_subnet_address_prefix  = "10.80.0.192/26"
    primary_bastion_subnet_address_prefix              = "10.80.0.64/26"
    primary_gateway_subnet_address_prefix              = "10.80.0.128/27"
    primary_private_dns_resolver_subnet_address_prefix = "10.80.0.160/28"

    # IP Ranges Secondary
    # Regional Address Space: 10.60.0.0/16
    secondary_hub_address_space                          = "10.60.0.0/16"
    secondary_hub_virtual_network_address_space          = "10.60.0.0/22"
    secondary_firewall_subnet_address_prefix             = "10.60.0.0/26"
    secondary_firewall_management_subnet_address_prefix  = "10.60.0.192/26"
    secondary_bastion_subnet_address_prefix              = "10.60.0.64/26"
    secondary_gateway_subnet_address_prefix              = "10.60.0.128/27"
    secondary_private_dns_resolver_subnet_address_prefix = "10.60.0.160/28"
  }

  /*
  --- Custom Resource Group Identifier Replacements ---
  You can define custom resource group identifiers to use throughout the configuration.
  You can only use the templated variables and custom names in this section.
  NOTE: You cannot refer to another custom resource group identifier in this variable.
  */
  resource_group_identifiers = {
    management_resource_group_id             = "/subscriptions/$${subscription_id_management}/resourcegroups/$${management_resource_group_name}"
    ddos_protection_plan_resource_group_id   = "/subscriptions/$${subscription_id_connectivity}/resourcegroups/$${ddos_resource_group_name}"
    primary_connectivity_resource_group_id   = "/subscriptions/$${subscription_id_connectivity}/resourceGroups/$${connectivity_hub_primary_resource_group_name}"
    secondary_connectivity_resource_group_id = "/subscriptions/$${subscription_id_connectivity}/resourceGroups/$${connectivity_hub_secondary_resource_group_name}"
    dns_resource_group_id                    = "/subscriptions/$${subscription_id_connectivity}/resourceGroups/$${dns_resource_group_name}"
  }

  /*
  --- Custom Resource Identifier Replacements ---
  You can define custom resource identifiers to use throughout the configuration.
  You can only use the templated variables, custom names and customer resource group identifiers in this variable.
  NOTE: You cannot refer to another custom resource identifier in this variable.
  */
  resource_identifiers = {
    ama_change_tracking_data_collection_rule_id = "$${management_resource_group_id}/providers/Microsoft.Insights/dataCollectionRules/$${dcr_change_tracking_name}"
    ama_mdfc_sql_data_collection_rule_id        = "$${management_resource_group_id}/providers/Microsoft.Insights/dataCollectionRules/$${dcr_defender_sql_name}"
    ama_vm_insights_data_collection_rule_id     = "$${management_resource_group_id}/providers/Microsoft.Insights/dataCollectionRules/$${dcr_vm_insights_name}"
    ama_user_assigned_managed_identity_id       = "$${management_resource_group_id}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/$${ama_user_assigned_managed_identity_name}"
    log_analytics_workspace_id                  = "$${management_resource_group_id}/providers/Microsoft.OperationalInsights/workspaces/$${log_analytics_workspace_name}"
    ddos_protection_plan_id                     = "$${ddos_protection_plan_resource_group_id}/providers/Microsoft.Network/ddosProtectionPlans/$${ddos_protection_plan_name}"
  }
}

/*
--- Tags ---
This variable can be used to apply tags to all resources that support it. Some resources allow overriding these tags.
*/
tags = {
  deployed_by = "terraform"
  source      = "Azure Landing Zones Accelerator"
}

enable_telemetry = false
telemetry_additional_content = {
  deployed_by    = "alz-terraform-accelerator"
  correlation_id = "00000000-0000-0000-0000-000000000000"
}
