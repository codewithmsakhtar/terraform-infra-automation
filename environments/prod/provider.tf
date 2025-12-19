terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
         version = "~> 3.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "rg-dev-505"
    storage_account_name = "stgtestpipipeline555"
    container_name = "container555"
    key = "prod.tfstate"
    
  
}
}
provider "azurerm" {
  features {}
  subscription_id = "d0d75b6f-d90b-4fa3-b3d5-98e460461aea"
}
