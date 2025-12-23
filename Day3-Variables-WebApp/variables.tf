variable "location" {
  type        = string
  description = "Location"
  default     = "canadacentral"
}

variable "resourceGroup" {
  type        = string
  description = "Resource Group"
  default     = "FK-RG-DAY3"
}

variable "appServicePlan" {
  type        = string
  description = "App Service"
  default     = "FkAppServicePlan"
}

variable "webApp" {
  type        = string
  description = "Web App"
  default     = "fkmobileapp009"
}
