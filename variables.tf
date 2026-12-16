variable "stream_analytics_output_cosmosdbs" {
  description = <<EOT
Map of stream_analytics_output_cosmosdbs, attributes below
Required:
    - container_name
    - cosmosdb_account_key (or both of the two fields below)
    - cosmosdb_account_key_key_vault_id (with cosmosdb_account_key_key_vault_secret_name, reads cosmosdb_account_key from Key Vault instead)
    - cosmosdb_account_key_key_vault_secret_name (with cosmosdb_account_key_key_vault_id, reads cosmosdb_account_key from Key Vault instead)
    - cosmosdb_sql_database_id
    - name
    - stream_analytics_job_id
Optional:
    - authentication_mode
    - document_id
    - partition_key
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    container_name                             = string
    cosmosdb_account_key                       = optional(string)
    cosmosdb_account_key_key_vault_id          = optional(string)
    cosmosdb_account_key_key_vault_secret_name = optional(string)
    cosmosdb_sql_database_id                   = string
    name                                       = string
    stream_analytics_job_id                    = string
    authentication_mode                        = optional(string)
    document_id                                = optional(string)
    partition_key                              = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        v.cosmosdb_account_key != null || (v.cosmosdb_account_key_key_vault_id != null && v.cosmosdb_account_key_key_vault_secret_name != null)
      )
    ])
    error_message = "must set cosmosdb_account_key, or both cosmosdb_account_key_key_vault_id and cosmosdb_account_key_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        (v.cosmosdb_account_key_key_vault_id == null) == (v.cosmosdb_account_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both cosmosdb_account_key_key_vault_id and cosmosdb_account_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.stream_analytics_job_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        v.cosmosdb_account_key == null || (length(v.cosmosdb_account_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cosmosdb_sql_database_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        length(v.container_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        v.document_id == null || (length(v.document_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        v.partition_key == null || (length(v.partition_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_cosmosdbs : (
        v.authentication_mode == null || (contains(["ConnectionString", "Msi"], v.authentication_mode))
      )
    ])
    error_message = "must be one of: \"ConnectionString\", \"Msi\""
  }
}

