terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.65.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "d523b4a2-3265-4d79-84e5-8cc5334e2afd"
     client_id       = "5f066d44-6b0b-4871-bfd4-a0c783dc0d9f"
     client_secret   = "P028Q~NBbxUjOsQ9Yej4ED7ehz-JplJMzNNeYaFD"
     tenant_id       = "709e018b-3e21-4068-8bf8-2e6488685e42"

    features {}
}