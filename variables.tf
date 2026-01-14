variable "db_password" {
  description = "Master DB password"
  type        = string
  sensitive   = true
}

variable "db_username" {
  description = "Master DB username"
  type        = string
  default     = "appuser"
}

variable "db_name" {
  description = "Initial database name"
  type        = string
  default     = "appdb"
}
