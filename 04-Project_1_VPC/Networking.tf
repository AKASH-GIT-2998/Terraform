locals {
  common_tags = {
    Name      = "VPC_Code"
    ManagedBy = "Terraform"
    Project   = "Vampier_Project"
  }
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = merge(local.common_tags, {
    Name = "Project-1-VPC"
  })
}


resource "aws_subnet" "public-subnet" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  tags = merge(local.common_tags, {
    Name = "Project-1-Subnet"
  })
}

resource "aws_internet_gateway" "my-igw" {
  vpc_id = aws_vpc.main.id
  tags = merge(local.common_tags, {
    Name = "Project-1-IGW"
  })
}

resource "aws_route_table" "pub-rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my-igw.id # The public route table traffic should need to pass through the IGW
  }
  tags = merge(local.common_tags, {
    Name = "Project-1-Public-RT"
  })
}

resource "aws_route_table_association" "pub-ass-rt" {
  subnet_id      = aws_subnet.public-subnet.id # Associating the public subnet in the public route table association
  route_table_id = aws_route_table.pub-rt.id   # Associating the public route table in the public route table association
}