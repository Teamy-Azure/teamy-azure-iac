import {
  to = azurerm_dns_zone.main
  id = "/subscriptions/6cb7032f-2437-4f5e-91e8-676cb67e5444/resourceGroups/Personal.Workload.Raddest.RG/providers/Microsoft.Network/dnsZones/raddest.ca"
}

resource "azurerm_dns_zone" "main" {
  name                = "raddest.ca"
  resource_group_name = data.azurerm_resource_group.main.name
  tags                = {}

  lifecycle {
    prevent_destroy = true
  }
}
