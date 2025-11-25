variable "vnet_001" {
  description = "vnet creation"
  type = map(object({
    vnet_name = string
    vnet_location = string
    rg_name = string
    address_space = list(string)

    subnet = optional(list(object({
     name  = string
     address_prefixes = list(string)

    })
     ))
  }))

}

