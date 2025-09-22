# README — lovevery-vpc

## What is this?

Thin wrapper around `terraform-aws-modules/vpc/aws` with Lovevery defaults and tagging.

## Usage

```hcl
module "vpc" {
  source = "git::https://github.com/your-org/lovevery-vpc.git?ref=v1.0.0"

  name            = "vpc-main"
  cidr            = "10.0.0.0/16"
  azs             = ["us-east-1a","us-east-1b"]
  public_subnets  = ["10.0.1.0/24","10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24","10.0.12.0/24"]
}
```

## Versioning, Tag, and Release

We use semver (`vMAJOR.MINOR.PATCH`). Consumers should pin a tag.

```bash
# from main
VERSION=v1.0.0

git fetch origin
git checkout main
git pull
git tag -a "$VERSION" -m "Release $VERSION"
git push origin "$VERSION"

# (optional) Update rolling major tag
git tag -fa v1 -m "Update v1 to $VERSION"
git push origin v1 --force
```

Create a GitHub Release: **Releases → New release → choose tag (`v1.0.0`) → Publish**.