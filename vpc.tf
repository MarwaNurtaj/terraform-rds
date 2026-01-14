locals {
  vpc_id = "vpc-861518e1"

  rds_subnet_ids = [
    "subnet-e0d234a8",
    "subnet-a46c9ac2",
    "subnet-0149e458",
  ]

  rds_security_group_id = "sg-147fc36b"
}

data "aws_vpc" "selected" {
  id = local.vpc_id
}
