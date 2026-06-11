module "vpc" {

  source = "../../modules/vpc"

  name = "platform"

  environment = "dev"

  cluster_name = "platform-eks-dev"

  vpc_cidr = "10.0.0.0/16"
}


module "iam" {
  source = "../../modules/iam"

  cluster_name = "platform-eks-dev"
}

module "kms" {
  source = "../../modules/kms"

  environment = "dev"
}