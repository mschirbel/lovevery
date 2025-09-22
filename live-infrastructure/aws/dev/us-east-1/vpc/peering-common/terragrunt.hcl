include "root" {
  path   = find_in_parent_folders()
  expose = true
}

locals {
  account_vars = find_in_parent_folders("account.hcl")
  env_vars = find_in_parent_folders("env.hcl")
}

terraform {
  source = "tfr:///terraform-aws-modules/vpc-peering/aws?ref=v5.0.0"
}

inputs = {
  name = "my-vpc"
  peer = "common-vpc"
}