removed {
  from = azurerm_storage_blob.bull_run

  lifecycle {
    destroy = false
  }
}
