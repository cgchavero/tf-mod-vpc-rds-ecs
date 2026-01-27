output "region" {
    value = var.region
}

output "project" {
    value = var.project
}

output "vpcid" {
    value = aws_vpc.vpc.id
}

output "pubsubaz1" {
    value = aws_subnet.pub_sub_az1.id
}

output "pubsubaz2" {
    value = aws_subnet.pub_sub_az2.id
}

output "prvappsubaz1" {
    value = aws_subnet.prv_app_sub_az1.id
}

output "prvappsubaz2" {
    value = aws_subnet.prv_app_sub_az2.id
}

output "prvdbssubaz1" {
    value = aws_subnet.prv_dbs_sub_az1.id
}

output "prvdbssubaz2" {
    value = aws_subnet.prv_dbs_sub_az2.id
}

output "igw" {
    value = aws_internet_gateway.igw
}
