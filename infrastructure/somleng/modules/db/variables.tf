locals {
  database_identifier = var.database_identifier != "" ? var.database_identifier : var.identifier
}

data "aws_rds_cluster" "current" {
  cluster_identifier = local.database_identifier
}

variable "apply_immediately" {
  type        = bool
  default     = false
  description = "Specifies whether database modifications are applied immediately or during the next maintenance window."
}

variable "identifier" {}
variable "database_username" {}
variable "engine_version" {
  type        = string
  default     = null
  description = "Optional Aurora PostgreSQL engine version. Defaults to the latest available version."
}

variable "region" {}
variable "database_port" {
  default = 5432
}
variable "database_identifier" {
  default = ""
}

variable "min_capacity" {
  default = 0.5
}

variable "max_capacity" {
  default = 64.0
}
