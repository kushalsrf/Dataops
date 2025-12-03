variable "subnet_ids" { type = list(string) }
variable "db_name" {}
variable "db_user" {}
variable "db_password" {}

resource "aws_db_subnet_group" "rds_subnets" {
  name       = "codeops-rds-subnet-group"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "postgres" {
  identifier          = "codeops-postgres"
  engine              = "postgres"
  engine_version      = "13.7"
  instance_class      = "db.t3.medium"
  name                = var.db_name
  username            = var.db_user
  password            = var.db_password
  allocated_storage   = 20
  skip_final_snapshot = true
  db_subnet_group_name = aws_db_subnet_group.rds_subnets.name
}

output "rds_endpoint" { value = aws_db_instance.postgres.address }