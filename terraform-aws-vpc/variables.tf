variable "name" {
  description = "Name for the VPC (will be used for tagging)"
  type        = string
}

variable "cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "List of availability zones to use (e.g., [\"us-east-1a\", \"us-east-1b\"])"
  type        = list(string)
}

variable "public_subnets" {
  description = "List of public subnet CIDRs (must align with azs)"
  type        = list(string)
  default     = []
}

variable "private_subnets" {
  description = "List of private subnet CIDRs (must align with azs)"
  type        = list(string)
  default     = []
}

variable "enable_nat_gateway" {
  description = "Create NAT Gateways for private subnets"
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Use a single shared NAT Gateway (cost-saver) instead of one per AZ"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
