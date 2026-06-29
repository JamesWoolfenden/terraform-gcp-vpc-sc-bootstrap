# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
module "vpc_sc_bootstrap" {
  source          = "../../"
  org_id          = var.org_id
  policy_title    = var.policy_title
  project_numbers = var.project_numbers
  corp_ip_ranges  = var.corp_ip_ranges
}
