resource "azurerm_storage_blob" "assets" {
  for_each = setsubtract(fileset(local.dist_directory, "**"), ["index.html"])

  name                 = each.key
  storage_container_id = data.azurerm_storage_container.webcontent.id
  type                 = "Block"
  content_type         = endswith(lower(each.key), ".html") ? "text/html; charset=utf-8" : "application/octet-stream"
  source               = "${local.dist_directory}/${each.key}"
  content_md5          = filemd5("${local.dist_directory}/${each.key}")
}
