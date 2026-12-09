variable "billing_account_cost_management_exports" {
  description = <<EOT
Map of billing_account_cost_management_exports, attributes below
Required:
    - billing_account_id
    - name
    - recurrence_period_end_date
    - recurrence_period_start_date
    - recurrence_type
    - export_data_options (block):
        - time_frame (required)
        - type (required)
    - export_data_storage_location (block):
        - container_id (required)
        - root_folder_path (required)
Optional:
    - active
    - file_format
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    billing_account_id           = string
    name                         = string
    recurrence_period_end_date   = string
    recurrence_period_start_date = string
    recurrence_type              = string
    active                       = optional(bool)
    file_format                  = optional(string)
    export_data_options = object({
      time_frame = string
      type       = string
    })
    export_data_storage_location = object({
      container_id     = string
      root_folder_path = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}

