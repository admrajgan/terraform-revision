terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {
    resource_group_name   = "raj-rg"
    storage_account_name  = "mystorageaccountraj"
    container_name        = "tfstate"
    key                   = "qa.tfstate"
  }
}
provider "azurerm" {
  features {}
}
resource "azurerm_resource_group" "myRg" {
  name     = "terraform-revision"
  location = "eastus"
}