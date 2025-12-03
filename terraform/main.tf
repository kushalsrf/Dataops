module "vpc" {
  source = "./modules/vpc"
  cidr   = var.vpc_cidr
}

module "eks" {
  source       = "./modules/eks"
  cluster_name = var.eks_cluster_name
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.private_subnets
}

module "rds" {
  source = "../db"
}