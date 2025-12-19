terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.55.0"
    }
  }
 
}

provider "azurerm" {
  features {}
  subscription_id = "f5462578-ed0d-4878-93ea-2462f9a3dac4"
  #  tenant_id = "1449fb85-6c94-4b5d-bcf2-9410cee07ba5"
  #  client_id = "f819692e-a3ac-4a00-9436-688f6ea99999"
  #  client_secret =  "2dea7166-3d96-4740-b679-b6af49d08b6e"
} 


