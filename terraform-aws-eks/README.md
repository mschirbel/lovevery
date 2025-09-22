# README — lovevery-eks

## What is this?

Thin wrapper around `terraform-aws-modules/eks/aws` enabling IRSA, addons, and managed node groups with Lovevery defaults.

## Usage

```hcl
module "eks" {
  source          = "git::https://github.com/your-org/lovevery-eks.git?ref=v1.0.0"
  cluster_name    = "eks-dev"
  cluster_version = "1.29"
  vpc_id          = "vpc-xxxxxxxx"
  subnet_ids      = ["subnet-a","subnet-b"]
}
```

## Versioning, Tag, and Release

Semver (`vMAJOR.MINOR.PATCH`). Pin a tag in your Terraform source.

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

Create the GitHub Release for `v1.0.0` and publish.
