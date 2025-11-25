variable "rg_001" {
  description = "resource group creation"
  type = map(object({
    name = string
    location = string
    managed_by = optional(string)
    tags       = optional(map(string))
  }))   
}
