variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-west-1"
}

variable "project_name" {
  description = "Name prefix used for all resources"
  type        = string
  default     = "cloud-infra"
}
variable "db_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}

