resource "azurerm_storage_container" "webcontent" {
  name                  = "webcontent"
  storage_account_id    = azurerm_storage_account.main.id
  container_access_type = "private"

  lifecycle {
    prevent_destroy = true
  }
}
