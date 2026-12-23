output "authentication_strength_policy_x509_combination_configurations_id" {
  description = "Map of id values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations except keys with no id are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.id if v.id != null && length(v.id) > 0 }
}
output "authentication_strength_policy_x509_combination_configurations_allowed_issuer_skis" {
  description = "Map of allowed_issuer_skis values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations except keys with no allowed_issuer_skis are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.allowed_issuer_skis if v.allowed_issuer_skis != null && length(v.allowed_issuer_skis) > 0 }
}
output "authentication_strength_policy_x509_combination_configurations_allowed_policy_oids" {
  description = "Map of allowed_policy_oids values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations except keys with no allowed_policy_oids are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.allowed_policy_oids if v.allowed_policy_oids != null && length(v.allowed_policy_oids) > 0 }
}
output "authentication_strength_policy_x509_combination_configurations_applies_to_combinations" {
  description = "Map of applies_to_combinations values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations except keys with no applies_to_combinations are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.applies_to_combinations if v.applies_to_combinations != null && length(v.applies_to_combinations) > 0 }
}
output "authentication_strength_policy_x509_combination_configurations_authentication_strength_policy_id" {
  description = "Map of authentication_strength_policy_id values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations except keys with no authentication_strength_policy_id are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.authentication_strength_policy_id if v.authentication_strength_policy_id != null && length(v.authentication_strength_policy_id) > 0 }
}

