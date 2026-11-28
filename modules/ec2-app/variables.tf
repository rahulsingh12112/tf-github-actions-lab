variable "name" {
  description = "Name of the app. Used for the instance and security group names."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "instance_type must be t3.micro or t3.small."
  }
}

variable "subnet_id" {
  description = "Subnet to launch the instance in."
  type        = string
}