resource "azurerm_storage_blob" "kriegsspiel_app" {
  for_each = fileset(local.kriegsspiel_dist_directory, "**")

  name                 = "kriegsspiel/${each.key}"
  storage_container_id = data.azurerm_storage_container.webcontent.id
  type                 = "Block"
  content_type         = lookup(local.kriegsspiel_mime_types, lower(regex("\\.[^.]+$", each.key)), "application/octet-stream")
  source               = "${local.kriegsspiel_dist_directory}/${each.key}"
  content_md5          = filemd5("${local.kriegsspiel_dist_directory}/${each.key}")
}
