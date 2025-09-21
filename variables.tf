variable "rg_name" {
  description = "Name of the resource group"
  default     = "demo-rg"
}

variable "rg_location" {
  description = "Azure region"
  default     = "eastus"
}

variable "sa_name" {
  description = "Name of the storage account"
  default     = "demostorageacct123"
}
