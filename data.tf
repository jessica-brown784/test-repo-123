data "aws_eks_cluster" "eks_cluster" {
  name = var.eks_cluster_name
}

data "aws_eks_cluster_auth" "eks_auth" {
  name = data.aws_eks_cluster.eks_cluster.name
}
