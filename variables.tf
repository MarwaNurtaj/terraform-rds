variable "aws_region" {
  default = "ap-southeast-1"
}

variable "db_name" {
  default = "app_db"
}

variable "db_username" {
  sensitive = true
}

variable "db_password" {
  sensitive = true
}

variable "db_instance_class" {
  default = "db.t3.micro"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}
