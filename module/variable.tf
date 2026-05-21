variable "rg1" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "aks1" {
  type = map(object({
    name     = string
    location = string
    resource_group_name = string
  }))
}