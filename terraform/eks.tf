module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.24.0" # stable release that works with AWS provider 5.x

  cluster_name    = "${var.project}-${var.environment}-eks"
  cluster_version = "1.28" # Kubernetes version
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = concat(module.vpc.public_subnets, module.vpc.private_subnets)

  eks_managed_node_groups = {
    default = {
      desired_size   = 2
      max_size       = 3
      min_size       = 1
      instance_types = ["t3.medium"]
    }
  }

  enable_cluster_creator_admin_permissions = true
}
