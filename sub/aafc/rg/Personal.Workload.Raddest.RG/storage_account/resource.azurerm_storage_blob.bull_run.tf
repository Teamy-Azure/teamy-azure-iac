resource "azurerm_storage_blob" "bull_run" {
  name                 = "bull-run.html"
  storage_container_id = azurerm_storage_container.webcontent.id
  type                 = "Block"
  content_type         = "text/html; charset=utf-8"
  source_content       = file("${path.module}/bull-run.html")
}
