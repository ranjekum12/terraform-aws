# pathnex-eks-tf
This will create kubernetes cluster

Kindly change variable things like Account ID, VPC, Security Group.

Set `subnet_ids` in `terraform.tfvars` to existing subnet IDs in the configured AWS region. Use at least two distinct subnets in different Availability Zones, all in the same VPC; the same list is used for the EKS control plane and managed node group. Replace any stale subnet IDs before applying.

Video to follow - https://www.youtube.com/live/cG-0doSFUTU?si=wSC_rmqClBQ7Te67
