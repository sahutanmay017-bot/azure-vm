resource "azurerm_resource_group" "rg" {
    name = "test-rg"
    location = "Central India"
}

resource "azurerm_virtual_network" "vnet" {
    name = "test-vnet"
    address_space = ["10.0.0.0/16"]
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
    
}

resource "azurerm_subnet" "subnet-1" {
    name = "subnet-1"
    address_prefixes = ["10.0.2.0/24"]
    resource_group_name = azurerm_resource_group.rg.name
    virtual_network_name = azurerm_virtual_network.vnet.name
      
}

resource "azurerm_network_interface" "nic" {
    name = "test-nic"
    location = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name
    ip_configuration {
      name = "testconn"
      subnet_id = azurerm_subnet.subnet-1.id
      private_ip_address_allocation = "Dynamic"
    }
  
}


resource "azurerm_virtual_machine" "my-vm" {
    name = "my-vm"
    location = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name
    network_interface_ids = [azurerm_network_interface.nic.id]
    vm_size = "Standard_D2s_v3"

    storage_image_reference {
        publisher = "Canonical"
        offer = "0001-com-ubuntu-server-jammy"
        sku = "22_04-lts"
        version = "latest"
    }

    storage_os_disk {
        name = "myosdisk1"
        caching = "Readwrite"
        create_option = "FromImage"
        managed_disk_type = "Standard_LRS"
    }

    os_profile {
        computer_name = "hostname"
        admin_username = "testadmin"
        admin_password = "Password1234!"
    }

    os_profile_linux_config {
        disable_password_authentication = false
    }
    tags = {
        environment = "staging"
    }
  
}