# create vpc
resource "aws_vpc" "vpc" {
  cidr_block              = var.vpc_cidr
  instance_tenancy        = "default"
  enable_dns_hostnames    = true

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-vpc"
    
  }
}

# create internet gateway and attach it to vpc
resource "aws_internet_gateway" "igw" {
  vpc_id    = aws_vpc.vpc.id

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-igw"
  }
}

# use data source to get all avalablility zones in region
data "aws_availability_zones" "azs" {}

# create public subnet az1
resource "aws_subnet" "pub_sub_az1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.pub_sub_az1_cidr
  availability_zone       = data.aws_availability_zones.azs.names[0]
  map_public_ip_on_launch = true

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-pub-sub-az1"
  }
}

# create public subnet az2
resource "aws_subnet" "pub_sub_az2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.pub_sub_az2_cidr
  availability_zone       = data.aws_availability_zones.azs.names[1]
  map_public_ip_on_launch = true

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-pub-sub-az2"
  }
}

# create route table and add public route
resource "aws_route_table" "pub_rt" {
  vpc_id       = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-pub-rt"
  }
}

# associate public subnet az1 to "public route table"
resource "aws_route_table_association" "pub_sub_az1_rt_assoc" {
  subnet_id           = aws_subnet.pub_sub_az1.id
  route_table_id      = aws_route_table.pub_rt.id
}

# associate public subnet az2 to "public route table"
resource "aws_route_table_association" "pub_sub_az2_rt_assoc" {
  subnet_id           = aws_subnet.pub_sub_az2.id
  route_table_id      = aws_route_table.pub_rt.id
}

# create private app subnet az1
resource "aws_subnet" "prv_app_sub_az1" {
  vpc_id                   = aws_vpc.vpc.id
  cidr_block               = var.prv_app_sub_az1_cidr
  availability_zone        = data.aws_availability_zones.azs.names[0]
  map_public_ip_on_launch  = false

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-prv-app-sub-az1"
  }
}

# create private app subnet az2
resource "aws_subnet" "prv_app_sub_az2" {
  vpc_id                   = aws_vpc.vpc.id
  cidr_block               = var.prv_app_sub_az2_cidr
  availability_zone        = data.aws_availability_zones.azs.names[1]
  map_public_ip_on_launch  = false

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-prv-app-sub-az2"
  }
}

# create private data subnet az1
resource "aws_subnet" "prv_dbs_sub_az1" {
  vpc_id                   = aws_vpc.vpc.id
  cidr_block               = var.prv_dbs_sub_az1_cidr
  availability_zone        = data.aws_availability_zones.azs.names[0]
  map_public_ip_on_launch  = false

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-prv-dbs-sub-az1"
  }
}

# create private data subnet az2
resource "aws_subnet" "prv_dbs_sub_az2" {
  vpc_id                   = aws_vpc.vpc.id
  cidr_block               = var.prv_dbs_sub_az2_cidr
  availability_zone        = data.aws_availability_zones.azs.names[1]
  map_public_ip_on_launch  = false

  tags      = {
    Project = "${var.project}"
    Name    = "${var.project}-prv-dbs-sub-az2"
  }
}