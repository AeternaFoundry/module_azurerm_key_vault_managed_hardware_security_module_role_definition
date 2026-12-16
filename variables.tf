variable "key_vault_managed_hardware_security_module_role_definitions" {
  description = <<EOT
Map of key_vault_managed_hardware_security_module_role_definitions, attributes below
Required:
    - managed_hsm_id
    - name
Optional:
    - description
    - role_name
    - permission (block):
        - actions (optional)
        - data_actions (optional)
        - not_actions (optional)
        - not_data_actions (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    managed_hsm_id = string
    name           = string
    description    = optional(string)
    role_name      = optional(string)
    permission = optional(list(object({
      actions          = optional(list(string))
      data_actions     = optional(set(string))
      not_actions      = optional(list(string))
      not_data_actions = optional(set(string))
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definitions : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.name))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definitions : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_hsm_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definitions : (
        v.role_name == null || (length(v.role_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definitions : (
        v.permission == null || alltrue([for item in v.permission : (item.actions == null || (alltrue([for x in item.actions : length(x) > 0])))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definitions : (
        v.permission == null || alltrue([for item in v.permission : (item.not_actions == null || (alltrue([for x in item.not_actions : length(x) > 0])))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definitions : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

