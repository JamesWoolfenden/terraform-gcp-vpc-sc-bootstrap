output "access_policy_name" {
  description = "Pass this to terraform-gcp-vpc-sc-perimeter or terraform-gcp-vpc-sc-policy."
  value       = module.vpc_sc_bootstrap.access_policy_name
}
