variable "region" {
  type        = string
  default     = "us-east-1"
  description = "The AWS region where resources will be created."
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "The instance type for the EC2 instance."
}
