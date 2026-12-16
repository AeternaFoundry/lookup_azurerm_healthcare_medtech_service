variable "healthcare_medtech_service_lookup" {
  description = <<EOT
Map of healthcare_medtech_service_lookup, attributes below
Required:
    - name
    - workspace_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name         = string
    workspace_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.healthcare_medtech_service_lookup : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{1,22}[0-9a-zA-Z]$", v.name))
      )
    ])
    error_message = "The service name must start with a letter or number.  The account name can contain letters, numbers, and dashes. The final character must be a letter or a number. The service name length must be from 3 to 24 characters."
  }
  validation {
    condition = alltrue([
      for k, v in var.healthcare_medtech_service_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

