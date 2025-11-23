resource "azurerm_linux_virtual_machine" "vm" {
  name                = "vmMulticloud"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  size                = "Standard_B1s"

  admin_username = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]

  # Disque do sistema operacional (obrigatório)
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  # Imagem da VM (Ubuntu 20.04)
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"
  }

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("${path.module}/ssh/id_rsa.pub")
  }
}