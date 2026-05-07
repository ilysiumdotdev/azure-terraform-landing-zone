import {
    id = "/providers/Microsoft.Management/managementGroups/platform/providers/Microsoft.Authorization/roleAssignments/bb4e68bf-cee5-58bf-9456-6758da720624"
    to = module.management_groups[0].azapi_resource.policy_role_assignments["bb4e68bf-cee5-58bf-9456-6758da720624"]
}

import {
    id = "/subscriptions/292e98d0-28a0-4d0d-ae8d-2b8fbefeb7dc/resourceGroups/rg-management-eastus2/providers/Microsoft.OperationalInsights/workspaces/law-management-eastus2/providers/Microsoft.Authorization/roleAssignments/d20386e3-76d7-5e82-b09b-b1cca79468da"
    to = module.management_groups[0].azapi_resource.policy_role_assignments["d20386e3-76d7-5e82-b09b-b1cca79468da"]
}