variable "aws_region" { default = "us-east-1" }
variable "tfstate_bucket" { description = "S3 bucket for Terraform state" }
variable "tfstate_lock_table" { description = "DynamoDB table for state locking" }
variable "eks_cluster_name" { default = "codeops-eks" }
variable "vpc_cidr" { default = "10.0.0.0/16" }
variable "db_name" { default = "codeopsdb" }
variable "db_user" { default = "codeops" }
variable "db_password" { description = "DB password (recommend using secrets manager)" }