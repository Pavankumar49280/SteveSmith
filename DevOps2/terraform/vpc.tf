resource "aws_vpc" "my_vpc" {
  tags = {
    Name = "terra_vpc"
  }
  cidr_block           = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_hostnames = true
}

resource "aws_subnet" "my_subnet" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    name = "mu_subnet_01"
  }
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "myigw" {
  tags = {
    name = "internet_gate"
  }
  vpc_id = aws_vpc.my_vpc.id
}

resource "aws_route_table" "my_rt" {
  tags = {
    name = "my_route_table"
  }
  vpc_id = aws_vpc.my_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }
}

resource "aws_route_table_association" "my_rta1" {
  subnet_id      = aws_subnet.my_subnet.id
  route_table_id = aws_route_table.my_rt.id
}
