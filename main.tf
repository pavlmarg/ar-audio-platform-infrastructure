resource "azurerm_resource_group" "ar_audio_rg" {
  name     = "rg-ar-audio-platform-dev"
  location = "eastus" # You can change this to a region closer to you
}

resource "azurerm_virtual_network" "ar_audio_vnet" {
  name                = "vnet-ar-audio-platform-dev"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.ar_audio_rg.location
  resource_group_name = azurerm_resource_group.ar_audio_rg.name
}

resource "azurerm_subnet" "aks_subnet" {
  name                 = "snet-aks-cluster"
  resource_group_name  = azurerm_resource_group.ar_audio_rg.name
  virtual_network_name = azurerm_virtual_network.ar_audio_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}