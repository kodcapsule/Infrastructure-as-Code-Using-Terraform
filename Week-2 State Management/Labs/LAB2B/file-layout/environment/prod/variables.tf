variable "region" {
  type        = string
  default     = "us-east-1"
  description = "The AWS region to deploy the infrastructure to."

}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type."
}