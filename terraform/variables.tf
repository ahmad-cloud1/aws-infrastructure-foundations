variable "aws_region" {
  description = "AWS region where infrastructure will be deployed"
  type        = string
  default     = "eu-west-2"
}

variable "project_name" {
  description = "Name of this cloud infrastructure project"
  type        = string
  default     = "aws-infrastructure-foundations"
}