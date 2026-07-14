resource "azurerm_virtual_linux_virtual_machine" "vm1" {
  for_each = var.vms
  name                  = each.value.name
  resource_group_name   = each.value.azurerm_resource_group.rg1[each.key].name
  location              = each.value.location
  size                  = each.value.size
  admin_username        = each.value.admin_username
  network_interface_ids = [each.value.azurerm_network_interface.nic1[each.key].id]
  os_disk {
    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type
  }
  source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }
}