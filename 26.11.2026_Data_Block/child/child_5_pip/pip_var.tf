variable "child_pip" {
  type = map(object({
    pip_name = string
    pip_rg = string
    pip_location = string
    pip_allocation_method = string

    tag = map(string)
  }))
}
