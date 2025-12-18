variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "tflearn-rg"
}

variable "storage_account_name" {
  description = "Name of the storage account (must be globally unique, lowercase, no hyphens)"
  type        = string
  default     = "tflearnwebsite"

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Storage account name must be between 3-24 characters, lowercase letters and numbers only."
  }
}

variable "index_document" {
  description = "Name of the index document"
  type        = string
  default     = "index.html"
}

variable "error_document" {
  description = "Name of the error document"
  type        = string
  default     = "error.html"
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "Learning"
    Project     = "Terraform-Azure-Static-Website"
    ManagedBy   = "Terraform"
  }
}
