terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  skip_provider_registration = true
  environment                = var.azure_environment
}

variable "azure_environment" {
  type        = string
  default     = "public"
  description = "Use an explicitly configured Azure Stack environment only after validating provider support for the Hub build."
}

variable "location" {
  type    = string
  default = "local"
}

variable "resource_group_name" {
  type    = string
  default = "rg-trading-hybrid"
}

resource "azurerm_resource_group" "platform" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "platform" {
  name                = "trading-hub-vnet"
  location            = var.location
  resource_group_name = azurerm_resource_group.platform.name
  address_space       = ["10.20.0.0/16"]
}

resource "azurerm_subnet" "app" {
  name                 = "app"
  resource_group_name  = azurerm_resource_group.platform.name
  virtual_network_name = azurerm_virtual_network.platform.name
  address_prefixes     = ["10.20.1.0/24"]
}

output "resource_group" {
  value = azurerm_resource_group.platform.name
}
