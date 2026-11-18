# terraform-gcp-vpc-sc-bootstrap

[![Build Status](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap/workflows/Verify/badge.svg?branch=master)](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap)
[![Latest Release](https://img.shields.io/github/release/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap.svg)](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap/releases/latest)
[![GitHub tag (latest SemVer)](https://img.shields.io/github/tag/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap.svg?label=latest)](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap/releases/latest)
![Terraform Version](https://img.shields.io/badge/tf-%3E%3D1.9.0-blue.svg)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)
[![checkov](https://img.shields.io/badge/checkov-verified-brightgreen)](https://www.checkov.io/)

---

Safe first-step module for organisations new to VPC Service Controls. Creates the org-level access policy and a single perimeter in **dry-run mode only** — nothing is enforced until you're ready. Use the `access_policy_name` output to graduate to `terraform-gcp-vpc-sc-perimeter` or `terraform-gcp-vpc-sc-policy`.

```terraform
module "vpc_sc_bootstrap" {
  source  = "JamesWoolfenden/vpc-sc-bootstrap/gcp"
  version = "0.0.1"

  org_id       = "123456789012"
  policy_title = "Acme Corp VPC Service Controls"

  project_numbers = [
    "projects/111111111111",
  ]

  corp_ip_ranges = ["203.0.113.0/24"]
}
```

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google_access_context_manager_access_level.corp](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/access_context_manager_access_level) | resource |
| [google_access_context_manager_access_policy.default](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/access_context_manager_access_policy) | resource |
| [google_access_context_manager_service_perimeter.default](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/access_context_manager_service_perimeter) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_corp_ip_ranges"></a> [corp\_ip\_ranges](#input\_corp\_ip\_ranges) | Corporate IP ranges that are always allowed through (CIDR notation). | `list(string)` | `[]` | no |
| <a name="input_org_id"></a> [org\_id](#input\_org\_id) | GCP organization ID (numeric). | `string` | n/a | yes |
| <a name="input_policy_title"></a> [policy\_title](#input\_policy\_title) | Display title for the new access policy. | `string` | n/a | yes |
| <a name="input_project_numbers"></a> [project\_numbers](#input\_project\_numbers) | Project numbers to include in the dry-run perimeter (e.g. ['projects/123456789']). | `list(string)` | n/a | yes |
| <a name="input_restricted_services"></a> [restricted\_services](#input\_restricted\_services) | GCP API endpoints to observe in dry-run mode (e.g. 'bigquery.googleapis.com'). | `list(string)` | <pre>[<br/>  "bigquery.googleapis.com",<br/>  "storage.googleapis.com",<br/>  "container.googleapis.com"<br/>]</pre> | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_access_policy_name"></a> [access\_policy\_name](#output\_access\_policy\_name) | The access policy name to pass to perimeter and policy modules. |
| <a name="output_perimeter_name"></a> [perimeter\_name](#output\_perimeter\_name) | The dry-run perimeter name. |
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->

## Role and Permissions

<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang
# apply role
resource "google_project_iam_custom_role" "terraform_pike" {
  project     = "pike-477416"
  role_id     = "terraform_pike"
  title       = "terraform_pike"
  description = "A user with least privileges"
  permissions = [
    "accesscontextmanager.accessLevels.create",
    "accesscontextmanager.accessLevels.delete",
    "accesscontextmanager.accessLevels.get",
    "accesscontextmanager.accessLevels.update",
    "accesscontextmanager.accessPolicies.create",
    "accesscontextmanager.accessPolicies.delete",
    "accesscontextmanager.accessPolicies.get",
    "accesscontextmanager.accessPolicies.update"
  ]
}

# plan role
resource "google_project_iam_custom_role" "terraform_pike_plan" {
  project     = "pike-477416"
  role_id     = "terraform_pike_plan"
  title       = "terraform_pike_plan"
  description = "A user with least privileges"
  permissions = [
    "accesscontextmanager.accessLevels.get",
    "accesscontextmanager.accessPolicies.get"
  ]
}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->

## Related Projects

- [terraform-gcp-vpc-sc-perimeter](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-perimeter) — Add enforced perimeters to an existing access policy
- [terraform-gcp-vpc-sc-policy](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-policy) — Full org-wide access policy and perimeter management

## Help

**Got a question?**

File a GitHub [issue](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap/issues).

## Contributing

### Bug Reports & Feature Requests

Please use the [issue tracker](https://github.com/JamesWoolfenden/terraform-gcp-vpc-sc-bootstrap/issues) to report any bugs or file feature requests.

## Copyrights

Copyright © 2019-2026 James Woolfenden

## License

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

See [LICENSE](LICENSE) for full details.

Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements. See the NOTICE file
distributed with this work for additional information
regarding copyright ownership. The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License. You may obtain a copy of the License at

<https://www.apache.org/licenses/LICENSE-2.0>

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied. See the License for the
specific language governing permissions and limitations
under the License.

### Contributors

[![James Woolfenden][jameswoolfenden_avatar]][jameswoolfenden_homepage]<br/>[James Woolfenden][jameswoolfenden_homepage]

[jameswoolfenden_homepage]: https://github.com/jameswoolfenden
[jameswoolfenden_avatar]: https://github.com/jameswoolfenden.png?size=150
