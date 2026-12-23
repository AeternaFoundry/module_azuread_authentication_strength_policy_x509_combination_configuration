output "authentication_strength_policy_x509_combination_configurations_id" {
  description = "Map of id values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.id }
}
output "authentication_strength_policy_x509_combination_configurations_allowed_issuer_skis" {
  description = "Map of allowed_issuer_skis values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.allowed_issuer_skis }
}
output "authentication_strength_policy_x509_combination_configurations_allowed_policy_oids" {
  description = "Map of allowed_policy_oids values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.allowed_policy_oids }
}
output "authentication_strength_policy_x509_combination_configurations_applies_to_combinations" {
  description = "Map of applies_to_combinations values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.applies_to_combinations }
}
output "authentication_strength_policy_x509_combination_configurations_authentication_strength_policy_id" {
  description = "Map of authentication_strength_policy_id values across all authentication_strength_policy_x509_combination_configurations, keyed the same as var.authentication_strength_policy_x509_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_x509_combination_configuration.authentication_strength_policy_x509_combination_configurations : k => v.authentication_strength_policy_id }
}

