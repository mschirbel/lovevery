module "lovevery_eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  # API endpoint exposure
  cluster_endpoint_public_access  = var.cluster_endpoint_public_access
  cluster_endpoint_private_access = var.cluster_endpoint_private_access

  # IRSA
  enable_irsa = var.enable_irsa

  # Core addons (override versions via variables if desired)
  cluster_addons = {
    vpc-cni = {
      most_recent = var.addons_most_recent
      version     = var.addon_versions.vpc_cni
    }
    coredns = {
      most_recent = var.addons_most_recent
      version     = var.addon_versions.coredns
    }
    kube-proxy = {
      most_recent = var.addons_most_recent
      version     = var.addon_versions.kube_proxy
    }
  }

  # Managed node groups (pass-through map; see variables.tf for schema hint)
  eks_managed_node_groups = var.eks_managed_node_groups

  # Access entries (for fine-grained auth to the cluster)
  access_entries = var.access_entries

  # Common tags
  tags = merge(
    {
      Project = "lovevery"
    },
    var.tags
  )
}
