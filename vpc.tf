# VPC
resource "aws_vpc" "tf_demo_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "tf_demo_vpc"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "tf_demo_igw" {
  vpc_id = aws_vpc.tf_demo_vpc.id
  tags = {
    Name = "tf_demo_igw"
  }
}

# Egress-Only Internet Gateway for IPv6
resource "aws_egress_only_internet_gateway" "tf_demo_eigw" {
  vpc_id = aws_vpc.tf_demo_vpc.id
  tags = {
    Name = "tf_demo_eigw"
  }
}

# Public Route Table
resource "aws_route_table" "tf_demo_route_table" {
  vpc_id = aws_vpc.tf_demo_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.tf_demo_igw.id
  }

  route {
    ipv6_cidr_block        = "::/0"
    egress_only_gateway_id = aws_egress_only_internet_gateway.tf_demo_eigw.id
  }

  tags = {
    Name = "tf_demo_public_route_table"
  }
}

# Private Route Table
resource "aws_route_table" "tf_demo_private_route_table" {
  vpc_id = aws_vpc.tf_demo_vpc.id

  # No IGW route for private

  tags = {
    Name = "tf_demo_private_route_table"
  }
}

# Public Subnet
resource "aws_subnet" "tf_demo_public_subnet" {
  vpc_id                  = aws_vpc.tf_demo_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "tf_demo_public_subnet"
  }
}

# Private Subnet
resource "aws_subnet" "tf_demo_private_subnet" {
  vpc_id            = aws_vpc.tf_demo_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "tf_demo_private_subnet"
  }
}

# Public Route Table Association
resource "aws_route_table_association" "tf_demo_public_route_table_association" {
  subnet_id      = aws_subnet.tf_demo_public_subnet.id
  route_table_id = aws_route_table.tf_demo_route_table.id
}

# Private Route Table Association
resource "aws_route_table_association" "tf_demo_private_route_table_association" {
  subnet_id      = aws_subnet.tf_demo_private_subnet.id
  route_table_id = aws_route_table.tf_demo_private_route_table.id
}
