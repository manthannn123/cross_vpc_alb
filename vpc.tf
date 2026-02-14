resource "aws_vpc" "lb_vpc1" {
  cidr_block           = "10.0.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = {
    Name = "lb_vpc1"
  }
}

resource "aws_vpc" "lb_vpc2" {
  cidr_block           = "192.168.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = {
    Name = "lb_vpc2"
  }
}
resource "aws_internet_gateway" "vpc1_igw" {
  vpc_id = aws_vpc.lb_vpc1.id
  tags = {
    Name = "vpc1_igw"
  }
}
resource "aws_vpc_peering_connection" "vpc1_peer" {
  vpc_id      = aws_vpc.lb_vpc1.id
  peer_vpc_id = aws_vpc.lb_vpc2.id
  auto_accept = true
}


resource "aws_internet_gateway" "vpc2_igw" {
  vpc_id = aws_vpc.lb_vpc2.id
  tags = {
    Name = "vpc2_igw"
  }
}

resource "aws_subnet" "vpc1_subnet1" {
  vpc_id                  = aws_vpc.lb_vpc1.id
  cidr_block              = "10.0.0.0/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1a"
  tags = {
    Name = "vpc1_subnet1"
  }
}

resource "aws_subnet" "vpc1_subnet2" {
  vpc_id                  = aws_vpc.lb_vpc1.id
  cidr_block              = "10.0.0.16/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1b"
  tags = {
    Name = "vpc1_subnet2"
  }
}

resource "aws_subnet" "vpc1_subnet3" {
  vpc_id                  = aws_vpc.lb_vpc1.id
  cidr_block              = "10.0.0.32/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1c"
  tags = {
    Name = "vpc1_subnet3"
  }
}

resource "aws_subnet" "vpc2_subnet1" {
  vpc_id                  = aws_vpc.lb_vpc2.id
  cidr_block              = "192.168.0.0/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1a"
  tags = {
    Name = "vpc2_subnet1"
  }
}
resource "aws_subnet" "vpc2_subnet2" {
  vpc_id                  = aws_vpc.lb_vpc2.id
  cidr_block              = "192.168.0.16/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1b"
  tags = {
    Name = "vpc2_subnet2"
  }
}

resource "aws_subnet" "vpc2_subnet3" {
  vpc_id                  = aws_vpc.lb_vpc2.id
  cidr_block              = "192.168.0.32/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1c"
  tags = {
    Name = "vpc2_subnet3"
  }
}

resource "aws_route_table" "vpc1_rt" {
  vpc_id = aws_vpc.lb_vpc1.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.vpc1_igw.id
  }
  route {
    cidr_block                = "192.168.0.0/24"
    vpc_peering_connection_id = aws_vpc_peering_connection.vpc1_peer.id
  }
  tags = {
    Name = "vpc1_rt"
  }
}

resource "aws_route_table_association" "vpc1_rt_assoc" {
  route_table_id = aws_route_table.vpc1_rt.id
  for_each = {
    "subnet1" = aws_subnet.vpc1_subnet1,
    "subnet2" = aws_subnet.vpc1_subnet2,
    "subnet3" = aws_subnet.vpc1_subnet3,
  }
  subnet_id = each.value.id
}

resource "aws_route_table" "vpc2_rt" {
  vpc_id = aws_vpc.lb_vpc2.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.vpc2_igw.id
  }
  route {
    cidr_block                = "10.0.0.0/24"
    vpc_peering_connection_id = aws_vpc_peering_connection.vpc1_peer.id
  }

  tags = {
    Name = "vpc2_rt"
  }
}

resource "aws_route_table_association" "vpc2_rt_assoc" {
  route_table_id = aws_route_table.vpc2_rt.id
  for_each = {
    "subnet1" = aws_subnet.vpc2_subnet1,
    "subnet2" = aws_subnet.vpc2_subnet2,
    "subnet3" = aws_subnet.vpc2_subnet3
  }
  subnet_id = each.value.id
}
