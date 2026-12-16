resource "aws_vpc" "lancat-vpc-1" {
  tags = { Name = "lancat-vpc-1"}
  cidr_block = "10.0.0.0/16"
}




resource "aws_subnet" "sn-public-1" {
  vpc_id                  = aws_vpc.lancat-vpc-1.id
  map_public_ip_on_launch = true
  tags                    = {Name = "sn-public-1"}
  cidr_block = "10.0.1.0/24"
}




resource "aws_subnet" "sn-private-1" {
  vpc_id = aws_vpc.lancat-vpc-1.id
  tags   = {Name = "sn-private-1"}
  cidr_block = "10.0.2.0/24"
}




resource "aws_security_group" "security-g-websrv" {
  name   = "security-g-websrv"
  vpc_id = aws_vpc.lancat-vpc-1.id




  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }




  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }




  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }




  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }




  tags = { Name = "security-g-websrv" }
}




resource "aws_instance" "websrv-manage-page" {
  tags                   = {Name = "websrv-manage-page"}
  subnet_id              = aws_subnet.sn-public-1.id
  instance_type          = "t2.micro"
  ami                    = data.aws_ami.al2023.id
  key_name               = data.aws_key_pair.vockey.key_name
  vpc_security_group_ids = [aws_security_group.security-g-websrv.id]
}




resource "aws_instance" "websrv-view-page" {
  tags                   = {Name = "websrv-view-page"}
  subnet_id              = aws_subnet.sn-public-1.id
  instance_type          = "t2.micro"
  ami                    = data.aws_ami.al2023.id
  key_name               = data.aws_key_pair.vockey.key_name
  vpc_security_group_ids = [aws_security_group.security-g-websrv.id]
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




    ingress {
    to_port    = 22
    rule_no    = 94
    protocol   = "tcp"
    from_port  = 22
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
    nat_gateway_id = aws_nat_gateway.nat-gateway-public-1.id
    cidr_block     = "0.0.0.0/0"
  }
}


resource "aws_eip" "eip-public" {
  tags = { Name = "eip-public" }
}
resource "aws_nat_gateway" "nat-gateway-public-1" {
  tags              = { Name = "nat-gateway-public-1" }
  subnet_id         = aws_subnet.sn-public-1.id
  connectivity_type = "public"
  allocation_id     = aws_eip.eip-public.id
}




resource "aws_internet_gateway" "igw-lancat" {
  vpc_id = aws_vpc.lancat-vpc-1.id
  tags = {
    Name = "igw-lancat"
  }
}




resource "aws_s3_bucket" "s3-bucket-1" {
  bucket = "s3-bucket-1"
  region = "us-east-1"
  tags = {
    Name       = "s3-bucket-1"
  }
}




data "aws_ami" "al2023" {
  most_recent = true




  owners = [
    "amazon",
  ]




  filter {
    name = "name"




    values = [
      "al2023-ami-2023*-x86_64",
    ]
  }
}




data "aws_key_pair" "vockey" {
  key_name = "vockey"
}