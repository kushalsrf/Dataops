variable "cluster_name" {}
variable "vpc_id" {}
variable "subnet_ids" { type = list(string) }

resource "aws_eks_cluster" "cluster" {
  name     = var.cluster_name
  role_arn = var.cluster_role_arn
  vpc_config { subnet_ids = var.subnet_ids }
}

resource "aws_eks_node_group" "nodes" {
  cluster_name    = aws_eks_cluster.cluster.name
  node_group_name = "codeops-nodegroup"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.subnet_ids
  scaling_config { desired_size = 2; max_size = 4; min_size = 1 }
}

output "cluster_endpoint" { value = aws_eks_cluster.cluster.endpoint }