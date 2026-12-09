# Brainboard auto-generated file.

resource "aws_vpc" "lancat-vpc-1" {
  tags = { Name = "lancat-vpc-1"}
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "sn-public-1" {
  vpc_id = aws_vpc.vpc.id
  tags   = {Name: "sn-public-1"}
}

resource "aws_subnet" "sn-private-1" {
  vpc_id = aws_vpc.vpc.id
  tags   = {Name: "sn-private-1"}
}

resource "aws_instance" "websrv-manage-page" {
  tags          = {Name: "wbsrv-manage-page"}
  subnet_id     = aws_subnet.sn-public-1.id
  instance_type = "t2.micro"
}

resource "aws_instance" "websrv-view-page" {
  tags          = {Name: "websrv-view-page"}
  subnet_id     = aws_subnet.sn-public-1.id
  instance_type = "t2.micro"
}

