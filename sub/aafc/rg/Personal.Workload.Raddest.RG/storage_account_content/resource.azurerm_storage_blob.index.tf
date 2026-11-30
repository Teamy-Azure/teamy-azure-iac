resource "azurerm_storage_blob" "index" {
  name                 = "index.html"
  storage_container_id = data.azurerm_storage_container.webcontent.id
  type                 = "Block"
  content_type         = "text/html; charset=utf-8"
  source               = "${local.dist_directory}/index.html"
  content_md5          = filemd5("${local.dist_directory}/index.html")

  depends_on = [azurerm_storage_blob.assets]
}
