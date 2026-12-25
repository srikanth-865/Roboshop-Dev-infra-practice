module "vpc"{
    source = "git::https://github.com/srikanth-865/terraform-aws-vpc.git?ref=main"
    project = var.project
    environment = var.environment
    is_peering_require = false
}
