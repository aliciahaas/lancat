# Brainboard auto-generated file.

resource "aws_vpc" "lancat-vpc-1" {
  tags = { Name = "lancat-vpc-1"}
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "sn-public-1" {
  vpc_id = aws_vpc.lancat-vpc-1.id
  tags   = {Name = "sn-public-1"}
}

resource "aws_subnet" "sn-private-1" {
  vpc_id = aws_vpc.lancat-vpc-1.id
  tags   = {Name = "sn-private-1"}
}

resource "aws_instance" "websrv-manage-page" {
  tags          = {Name = "websrv-manage-page"}
  subnet_id     = aws_subnet.sn-public-1.id
  instance_type = "t2.micro"
}

resource "aws_instance" "websrv-view-page" {
  tags          = {Name = "websrv-view-page"}
  subnet_id     = aws_subnet.sn-public-1.id
  instance_type = "t2.micro"
}

resource "aws_network_acl" "nacl_public_subnet" {
  vpc_id     = aws_vpc.lancat-vpc-1.id
  subnet_ids = [aws_subnet.sn-public-1.id]
   egress {
    to_port    = 65535
    rule_no    = 90
    protocol   = "tcp"
    from_port  = 1024
    cidr_block = "0.0.0.0/0"
    action     = "allow"
  }

  egress {
    rule_no    = 91
    protocol   = "tcp"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 80
    to_port    = 80
  }

  ingress {
    to_port    = 443
    rule_no    = 92
    protocol   = "tcp"
    from_port  = 443
    cidr_block = "0.0.0.0/0"
    action     = "allow"
  }

  ingress {
    to_port    = 80
    rule_no    = 93
    protocol   = "tcp"
    from_port  = 80
    cidr_block = "0.0.0.0/0"
    action     = "allow"
  }
}

resource "aws_route_table" "public-sn-route-table" {
  vpc_id = aws_vpc.lancat-vpc-1.id
  tags   = { Name = "public-sn-route-table" }
  route {
    gateway_id = aws_internet_gateway.igw-lancat.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table" "private-sn-route-table" {
  vpc_id = aws_vpc.lancat-vpc-1.id
  tags   = { Name = "rt-private-nwl-346" }

  route {
    nat_gateway_id = aws_nat_gateway.ngw-public-nwl-346.id
    cidr_block     = "0.0.0.0/0"
  }
}

//TODO: Change Name
resource "aws_nat_gateway" "ngw-public-nwl-346" {
  tags              = { Name = "ngw-public-nwl-346" }
  subnet_id         = aws_subnet.sn-public-1.id
  connectivity_type = "public"
}

resource "aws_internet_gateway" "igw-lancat" {
  vpc_id = aws_vpc.lancat-vpc-1.id
  tags = {
    Name = "igw-lancat"
  }
}