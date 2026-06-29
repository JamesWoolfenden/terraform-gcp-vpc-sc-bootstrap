output "access_policy_name" {
  description = "The access policy name to pass to perimeter and policy modules."
  value       = google_access_context_manager_access_policy.default.name
}

output "perimeter_name" {
  description = "The dry-run perimeter name."
  value       = google_access_context_manager_service_perimeter.default.name
}
