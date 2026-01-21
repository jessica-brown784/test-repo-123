terraform {
  required_providers {
    okta = {
      source  = "okta/okta"
      version = "~> 5.2.0"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"

  default_tags {
    tags = {
      Terraform   = true
      Environment = "${var.environment}"
      Name        = "${var.name}"
      ManagedBy   = "Structurizr"
    }
  }
}

provider "kubernetes" {
  host                   = data.aws_eks_cluster.eks_cluster.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.eks_cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.eks_auth.token
}

provider "cloudflare" {}
