# Brainboard auto-generated file.

resource "aws_vpc" "vpc" {
  tags = merge(var.tags, {})
}

resource "aws_subnet" "sn-public-1" {
  vpc_id = aws_vpc.vpc.id
  tags   = merge(var.tags, {})
}

resource "aws_subnet" "sn-private-1" {
  vpc_id = aws_vpc.vpc.id
  tags   = merge(var.tags, {})
}

resource "aws_instance" "websrv-manage-page" {
  tags          = merge(var.tags, {})
  subnet_id     = aws_subnet.sn-public-1.id
  instance_type = "t2.micro"
}

resource "aws_instance" "websrv-view-page" {
  tags          = merge(var.tags, {})
  subnet_id     = aws_subnet.sn-public-1.id
  instance_type = "t2.micro"
}

