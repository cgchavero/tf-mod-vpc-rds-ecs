# Configure aws provider
provider "aws" {
    region = var.region
    profile = "default"
}

# Create VPC
module "vpc-mod" {
    source = "../tf-mods/tf-mod-vpc"
    region = var.region
    project = var.project
    vpc_cidr = var.vpc_cidr
    pub_sub_az1_cidr = var.pub_sub_az1_cidr
    pub_sub_az2_cidr = var.pub_sub_az2_cidr
    prv_app_sub_az1_cidr = var.prv_app_sub_az1_cidr
    prv_app_sub_az2_cidr = var.prv_app_sub_az2_cidr
    prv_dbs_sub_az1_cidr = var.prv_dbs_sub_az1_cidr
    prv_dbs_sub_az2_cidr = var.prv_dbs_sub_az2_cidr
}
