variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version for the cluster (e.g., 1.29)"
  type        = string
  default     = "1.29"
}

variable "vpc_id" {
  description = "VPC ID where EKS will be deployed"
  type        = string
}

variable "subnet_ids" {
  description = "Subnets for worker nodes and control plane ENIs (typically private subnets)"
  type        = list(string)
}

variable "cluster_endpoint_public_access" {
  description = "Whether the EKS API server endpoint is publicly accessible"
  type        = bool
  default     = true
}

variable "cluster_endpoint_private_access" {
  description = "Whether the EKS API server endpoint is privately accessible"
  type        = bool
  default     = true
}

variable "enable_irsa" {
  description = "Enable IAM Roles for Service Accounts (OIDC provider)"
  type        = bool
  default     = true
}

variable "addons_most_recent" {
  description = "If true, install the most recent compatible addon versions"
  type        = bool
  default     = true
}

variable "addon_versions" {
  description = "Explicit addon versions; leave empty strings to use most_recent"
  type = object({
    vpc_cni   : string
    coredns   : string
    kube_proxy: string
  })
  default = {
    vpc_cni    = ""
    coredns    = ""
    kube_proxy = ""
  }
}

variable "eks_managed_node_groups" {
  description = <<EOT
Map of managed node group definitions. Example:
{
  bottlerocket = {
    ami_type       = "BOTTLEROCKET_x86_64"
    instance_types = ["m6i.large"]
    desired_size   = 2
    min_size       = 1
    max_size       = 4
    subnet_ids     = null  # or list of subnet IDs to override cluster subnets
    capacity_type  = "ON_DEMAND" # or "SPOT"
    labels         = { role = "app" }
    taints         = []
    update_config  = { max_unavailable = 1 }
  }
  general = {
    ami_type       = "AL2_x86_64"
    instance_types = ["t3.large"]
    desired_size   = 2
    min_size       = 1
    max_size       = 3
    capacity_type  = "ON_DEMAND"
  }
}
EOT
  type = map(any)
  default = {}
}

variable "access_entries" {
  description = <<EOT
List of access entries passed to the EKS module (fine-grained cluster access).
Example:
[
  {
    principal_arn = "arn:aws:iam::123456789012:role/your-admin-role"
    kubernetes_groups = ["system:masters"]
    policy_associations = [
      {
        policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
        access_scope = {
          type = "cluster"
        }
      }
    ]
  }
]
EOT
  type    = list(any)
  default = []
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
