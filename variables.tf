variable "authentication_strength_policy_x509_combination_configurations" {
  description = <<EOT
Map of authentication_strength_policy_x509_combination_configurations, attributes below
Required:
    - applies_to_combinations
    - authentication_strength_policy_id
Optional:
    - allowed_issuer_skis
    - allowed_policy_oids
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    applies_to_combinations           = set(string)
    authentication_strength_policy_id = string
    allowed_issuer_skis               = optional(set(string))
    allowed_policy_oids               = optional(set(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.authentication_strength_policy_x509_combination_configurations : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.authentication_strength_policy_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.authentication_strength_policy_x509_combination_configurations : (
        alltrue([for x in v.applies_to_combinations : contains(["x509CertificateMultiFactor", "x509CertificateSingleFactor"], x)])
      )
    ])
    error_message = "must be one of: \"x509CertificateMultiFactor\", \"x509CertificateSingleFactor\""
  }
  validation {
    condition = alltrue([
      for k, v in var.authentication_strength_policy_x509_combination_configurations : (
        v.allowed_issuer_skis == null || (alltrue([for x in v.allowed_issuer_skis : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.authentication_strength_policy_x509_combination_configurations : (
        v.allowed_policy_oids == null || (alltrue([for x in v.allowed_policy_oids : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
}

