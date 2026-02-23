variable "workspace_name" {
  type        = string
  description = "The display name of the Fabric workspace."
  default     = "Terraform demo"
}

variable "workspace_description" {
  type        = string
  description = "The description of the Fabric workspace."
  default     = "Workspace created via Terraform provider for Microsoft Fabric"
}

variable "capacity_name" {
  type        = string
  description = "The display name of the Fabric Capacity to assign to the workspace."
  default     = "saammarfabt1"
}

variable "adls_gen2_url" {
  type        = string
  description = "The ADLS Gen2 storage account URL."
  default     = "https://datalakeblueshiftprod.dfs.core.windows.net/"
}
