terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "devops" {
  name     = "devops-task4-rg"
  location = "eastus"
  tags = {
    project = "task4"
  }
}
