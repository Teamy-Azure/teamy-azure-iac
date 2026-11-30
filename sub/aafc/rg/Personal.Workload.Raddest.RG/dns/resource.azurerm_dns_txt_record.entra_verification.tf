import {
  to = azurerm_dns_txt_record.entra_verification
  id = "/subscriptions/6cb7032f-2437-4f5e-91e8-676cb67e5444/resourceGroups/Personal.Workload.Raddest.RG/providers/Microsoft.Network/dnsZones/raddest.ca/TXT/@"
}

resource "azurerm_dns_txt_record" "entra_verification" {
  name                = "@"
  zone_name           = azurerm_dns_zone.main.name
  resource_group_name = azurerm_dns_zone.main.resource_group_name
  ttl                 = 3600

  record {
    value = "MS=ms36631124"
  }

  lifecycle {
    prevent_destroy = true
  }
}
