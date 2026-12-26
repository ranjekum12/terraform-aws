variable "instance_name" {
  type = list(string)
  default = ["security-mkt-stage61-1", "security-mkt-stage61-2"]
  description = "List of instance names"
  validation {
    condition     = length(var.instance_name) == 2
    error_message = "Instance name list must contain exactly 2 elements."
  }
}

variable "instance_type" {
  type = string
  default = "t3.micro"
  description = "Instance type"
}

variable "ami" {
  type = string
  default = "ami-02167eae61967e403"
  description = "AMI ID"
}
