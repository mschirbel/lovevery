# README — lovevery-rds

## What is this?

Thin wrapper around `terraform-aws-modules/rds/aws` with sane, production-friendly defaults (encryption, Multi-AZ optional, Secrets Manager support).

## Usage

```hcl
module "rds" {
  source                     = "git::https://github.com/your-org/lovevery-rds.git?ref=v1.0.0"
  identifier                 = "app-db"
  engine                     = "postgres"
  family                     = "postgres16"
  instance_class             = "db.t3.medium"
  subnet_ids                 = ["subnet-a","subnet-b"]
  vpc_security_group_ids     = ["sg-xxxxxxxx"]
  manage_master_user_password = true
}
```

## Versioning, Tag, and Release

Semver (`vMAJOR.MINOR.PATCH`). Pin a tag in Terraform.

```bash
# from main
VERSION=v1.0.0

git fetch origin
git checkout main
git pull
git tag -a "$VERSION" -m "Release $VERSION"
git push origin "$VERSION"

# (optional) rolling major tag
git tag -fa v1 -m "Update v1 to $VERSION"
git push origin v1 --force
```

Create the GitHub Release: pick `v1.0.0`, generate notes, publish.
