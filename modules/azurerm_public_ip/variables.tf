variable "pip" {
  description = "pip creation"
  type = map(object({
    pip_name = string
    rg_name  = string
    location = string
    allocation_method = string
    sku      = string
  }))
  
}

