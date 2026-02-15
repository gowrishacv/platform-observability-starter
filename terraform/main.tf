terraform {
  required_version = ">= 1.6.0"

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

resource "azurerm_resource_group" "observability" {
  name     = "rg-observability-weu-001"
  location = "westeurope"
}

resource "azurerm_log_analytics_workspace" "platform" {
  name                = "law-platform-weu-001"
  location            = azurerm_resource_group.observability.location
  resource_group_name = azurerm_resource_group.observability.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_action_group" "ops" {
  name                = "ag-platform-ops"
  resource_group_name = azurerm_resource_group.observability.name
  short_name          = "platops"
}
