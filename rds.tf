resource "aws_db_subnet_group" "this" {
  name       = "rds-subnet-group"
  subnet_ids = local.rds_subnet_ids

  tags = {
    Name = "rds-subnet-group"
  }
}

resource "aws_db_instance" "this" {
  identifier = "app-mysql-db"

  engine         = "mysql"
  engine_version = "8.0.40"
  instance_class = "db.t3.medium"

  allocated_storage = 50
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
  port     = 3306

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [local.rds_security_group_id]

  publicly_accessible = false
  multi_az            = false

  backup_retention_period = 7
  deletion_protection     = true
  skip_final_snapshot     = false
  final_snapshot_identifier = "app-mysql-final-snapshot"

  apply_immediately = true

  tags = {
    Name = "app-mysql"
  }
}
