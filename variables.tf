variable "org_id" {
  description = "GCP organization ID (numeric)."
  type        = string

  validation {
    condition     = length(trimspace(var.org_id)) > 0 && can(regex("^[0-9]+$", var.org_id)) && regex("^[0-9]+$", var.org_id) != null
    error_message = "org_id must be a non-empty numeric string (digits only)."
  }
}

variable "policy_title" {
  description = "Display title for the new access policy."
  type        = string

  validation {
    condition     = length(trimspace(var.policy_title)) > 0
    error_message = "policy_title must be a non-empty string."
  }
}

variable "project_numbers" {
  description = "Project numbers to include in the dry-run perimeter (e.g. ['projects/123456789'])."
  type        = list(string)

  validation {
    condition     = length(var.project_numbers) > 0 && alltrue([for p in var.project_numbers : can(regex("^projects/[0-9]+$", p)) && regex("^projects/[0-9]+$", p) != null])
    error_message = "project_numbers must be a non-empty list of project resource names like 'projects/123456789'."
  }
}

variable "restricted_services" {
  description = "GCP API endpoints to observe in dry-run mode (e.g. 'bigquery.googleapis.com')."
  type        = list(string)
  default = [
    "bigquery.googleapis.com",
    "storage.googleapis.com",
    "container.googleapis.com",
  ]

  validation {
    condition     = alltrue([for s in var.restricted_services : length(trimspace(s)) > 0])
    error_message = "Each restricted service must be a non-empty string."
  }
}

variable "corp_ip_ranges" {
  description = "Corporate IP ranges that are always allowed through (CIDR notation)."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for cidr in var.corp_ip_ranges : can(regex("^(?:[0-9]{1,3}\\.){3}[0-9]{1,3}(?:/(?:[0-9]|[12][0-9]|3[0-2]))?$", cidr)) && regex("^(?:[0-9]{1,3}\\.){3}[0-9]{1,3}(?:/(?:[0-9]|[12][0-9]|3[0-2]))?$", cidr) != null])
    error_message = "Each corp_ip_range must be a valid CIDR string."
  }
}
