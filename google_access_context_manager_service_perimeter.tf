resource "google_access_context_manager_access_policy" "default" {
  parent = "organizations/${var.org_id}"
  title  = var.policy_title
}

resource "google_access_context_manager_access_level" "corp" {
  count  = length(var.corp_ip_ranges) > 0 ? 1 : 0
  parent = "accessPolicies/${google_access_context_manager_access_policy.default.name}"
  name   = "accessPolicies/${google_access_context_manager_access_policy.default.name}/accessLevels/corp_network"
  title  = "Corporate network"

  basic {
    conditions {
      ip_subnetworks = var.corp_ip_ranges
    }
  }
}

resource "google_access_context_manager_service_perimeter" "default" {
  parent                    = "accessPolicies/${google_access_context_manager_access_policy.default.name}"
  name                      = "accessPolicies/${google_access_context_manager_access_policy.default.name}/servicePerimeters/bootstrap"
  title                     = "Bootstrap perimeter (dry-run)"
  perimeter_type            = "PERIMETER_TYPE_REGULAR"
  use_explicit_dry_run_spec = true

  spec {
    resources           = var.project_numbers
    restricted_services = var.restricted_services
    access_levels = length(var.corp_ip_ranges) > 0 ? [
      google_access_context_manager_access_level.corp[0].name
    ] : []
  }
}
