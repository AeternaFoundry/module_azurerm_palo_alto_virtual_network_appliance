variable "palo_alto_virtual_network_appliances" {
  description = <<EOT
Map of palo_alto_virtual_network_appliances, attributes below
Required:
    - name
    - virtual_hub_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name           = string
    virtual_hub_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_virtual_network_appliances : (
        can(regex("^.{1,256}$", v.name))
      )
    ])
    error_message = "must be between 1 and 256 characters in length"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_virtual_network_appliances : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_hub_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

