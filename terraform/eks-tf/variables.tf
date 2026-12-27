variable "aws_region" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "subnet_ids" {
  description = "Existing subnet IDs for the EKS cluster and managed node group; provide subnets in at least two Availability Zones."
  type        = list(string)

  validation {
    condition     = length(var.subnet_ids) >= 2 && length(var.subnet_ids) == length(toset(var.subnet_ids))
    error_message = "Provide at least two distinct subnet IDs."
  }
}