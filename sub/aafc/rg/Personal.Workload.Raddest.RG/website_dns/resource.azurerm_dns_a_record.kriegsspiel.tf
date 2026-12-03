resource "azurerm_dns_a_record" "kriegsspiel" {
  name                = "kriegsspiel"
  zone_name           = data.azurerm_dns_zone.main.name
  resource_group_name = data.azurerm_dns_zone.main.resource_group_name
  ttl                 = 60
  target_resource_id  = one(data.azurerm_resources.traefik.resources).id
}
