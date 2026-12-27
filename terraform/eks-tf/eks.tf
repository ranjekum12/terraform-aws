locals {
  vpc_id                      = "vpc-0da03f0755d448d07"
  supported_control_plane_azs = toset(["us-east-1a", "us-east-1b", "us-east-1c", "us-east-1d", "us-east-1f"])
}

data "aws_subnet" "selected" {
  for_each = toset(var.subnet_ids)
  id       = each.value
}

resource "aws_eks_cluster" "campaign" {
  name     = "campaign-DEC-2026"
  role_arn = aws_iam_role.eks_cluster_role.arn
  version  = "1.36"

  upgrade_policy {
    support_type = "STANDARD"
  }

  vpc_config {
    subnet_ids = var.subnet_ids

    security_group_ids = [
      "sg-0b834226f90c29801"
    ]

    endpoint_public_access  = true
    endpoint_private_access = true

    public_access_cidrs = [
      "0.0.0.0/0"
    ]
  }
  zonal_shift_config {
    enabled = false
  }
  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster_policy
  ]

  lifecycle {
    precondition {
      condition = alltrue([
        for subnet in data.aws_subnet.selected : subnet.vpc_id == local.vpc_id
      ])
      error_message = "All subnet_ids must belong to VPC ${local.vpc_id}."
    }

    precondition {
      condition = alltrue([
        for subnet in data.aws_subnet.selected :
        contains(local.supported_control_plane_azs, subnet.availability_zone)
        ]) && length(toset([
          for subnet in data.aws_subnet.selected : subnet.availability_zone
      ])) >= 2
      error_message = "Control-plane subnets must span at least two supported us-east-1 Availability Zones: us-east-1a, us-east-1b, us-east-1c, us-east-1d, or us-east-1f."
    }
  }
}
