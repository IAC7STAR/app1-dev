resource "azurerm_network_interface" "app1_dev_nic" {
  name                = "nic-app1-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.app1_dev.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.dev_spoke_subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "app1_dev_vm" {
  name                = "vm-app1-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.app1_dev.name
  size                = "Standard_B2s"
  admin_username      = "iacadmin"
  admin_password      = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.app1_dev_nic.id
  ]

depends_on = [
    azurerm_virtual_network.hub_vnet
  ]
  
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2019-Datacenter"
    version   = "latest"
  }
}
