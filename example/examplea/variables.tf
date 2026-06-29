variable "org_id" {
  type        = string
  description = "GCP organization ID."

  validation {
    condition     = length(trimspace(var.org_id)) > 0
    error_message = "org_id must not be empty."
  }
}

variable "policy_title" {
  type        = string
  description = "Display title for the access policy."

  validation {
    condition     = length(trimspace(var.policy_title)) > 0
    error_message = "policy_title must not be empty."
  }
}

variable "project_numbers" {
  type        = list(string)
  description = "Project numbers to observe in dry-run mode."

  validation {
    condition     = length(var.project_numbers) > 0
    error_message = "project_numbers must contain at least one project number."
  }
}

variable "corp_ip_ranges" {
  type        = list(string)
  description = "Corporate IP ranges to allow through."
  default     = []

  validation {
    condition     = alltrue([for cidr in var.corp_ip_ranges : length(trimspace(cidr)) > 0])
    error_message = "corp_ip_ranges must not contain empty strings."
  }
}
