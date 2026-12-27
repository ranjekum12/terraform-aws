resource "aws_eks_node_group" "campaign-NG" {
  cluster_name    = aws_eks_cluster.campaign.name
  node_group_name = "campaign-adobe-ng"

  node_role_arn = aws_iam_role.eks_node_role.arn

  subnet_ids = var.subnet_ids

  version        = "1.36"
  ami_type       = "AL2023_x86_64_STANDARD"
  capacity_type  = "SPOT"
  instance_types = ["t3.medium"]
  disk_size      = 20

  scaling_config {
    desired_size = 2
    min_size     = 1
    max_size     = 3
  }

  tags = {
    "k8s.io/cluster-autoscaler/enabled"                          = "true"
    "k8s.io/cluster-autoscaler/${aws_eks_cluster.campaign.name}" = "owned"
  }

  lifecycle {
    ignore_changes = [
      scaling_config[0].desired_size
    ]
  }



  update_config {
    max_unavailable = 1
    update_strategy = "DEFAULT"
  }

  remote_access {
    ec2_ssh_key = "jenkins_key"

    source_security_group_ids = [
      "sg-0b834226f90c29801"
    ]
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_worker_node,
    aws_iam_role_policy_attachment.eks_cni,
    aws_iam_role_policy_attachment.eks_ecr
  ]
}
