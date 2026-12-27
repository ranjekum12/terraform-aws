#import {
#  to = aws_eks_cluster.campaign
#  id = "campaign"
#}
#
#import {
#  to = aws_eks_node_group.campaign
#  id = "campaign:campaign-ng"
#}
#
#import {
#  to = aws_eks_addon.ebs_csi
#  id = "campaign:aws-ebs-csi-driver"
#}
#
#import {
#  to = aws_eks_addon.coredns
#  id = "campaign:coredns"
#}
#
#import {
#  to = aws_eks_addon.node_monitoring
#  id = "campaign:eks-node-monitoring-agent"
#}
#
#import {
#  to = aws_eks_addon.pod_identity
#  id = "campaign:eks-pod-identity-agent"
#}
#
#import {
#  to = aws_eks_addon.external_dns
#  id = "campaign:external-dns"
#}
#
#import {
#  to = aws_eks_addon.kube_proxy
#  id = "campaign:kube-proxy"
#}
#
#import {
#  to = aws_eks_addon.metrics_server
#  id = "campaign:metrics-server"
#}
#
#import {
#  to = aws_eks_addon.vpc_cni
#  id = "campaign:vpc-cni"
#}
#import {
#  to = aws_iam_role.ebs_csi
#  id = "campaign-AmazonEKSPodIdentityAmazonEBSCSIDriverRole"
#}