
resource "aws_vpc" "my_vpc" {
 cidr_block = "10.0.0.0/16"
 enable_dns_support = true
 enable_dns_hostnames = true
 tags = {
    Name = var.project_name
 }
}

resource "aws_internet_gateway" "my-ig" {
    vpc_id = aws_vpc.my_vpc.id
    tags = {
        Name = "${var.project_name}-ig" // ${} -> string interpolation
    }
} 


resource "aws_subnet" "public_subnet_A" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "us-west-1a"
    map_public_ip_on_launch = true
    tags = {
        Name = "${var.project_name}-subnet_A"
    }
}


resource "aws_subnet" "public_subnet_B" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.2.0/24"
    availability_zone = "us-west-1b"
    map_public_ip_on_launch = true
    tags = {
        Name = "${var.project_name}-subnet_B"
    }
}

resource "aws_subnet" "private_subnet_A" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.3.0/24"
    availability_zone = "us-west-1a"
    map_public_ip_on_launch = false
    tags = {
        Name = "${var.project_name}-subnet_A"
    }
}

resource "aws_subnet" "private_subnet_B" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.4.0/24"
    availability_zone = "us-west-1b"
    map_public_ip_on_launch = false
    tags = {
        Name = "${var.project_name}-subnet_B"
    }
}

resource "aws_subnet" "db_subnet_A" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.5.0/24"
    availability_zone = "us-west-1a"
    map_public_ip_on_launch = false
    tags = {
        Name = "${var.project_name}-subnet_A"
    }
}

resource "aws_subnet" "db_subnet_B" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.6.0/24"
    availability_zone = "us-west-1b"
    map_public_ip_on_launch = false
    tags = {
        Name = "${var.project_name}-subnet_B"
    }
}

// Public Route Tables with Association

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.my_vpc.id
  route {
    cidr_block = "0.0.0.0/0" // everywhere
    gateway_id = aws_internet_gateway.my-ig.id
  }
}

resource "aws_route_table_association" "public_route_table_asc_A" {
    subnet_id = aws_subnet.public_subnet_A.id
    route_table_id = aws_route_table.public_route_table.id
}

resource "aws_route_table_association" "public_route_table_asc_B" {
    subnet_id = aws_subnet.public_subnet_B.id
    route_table_id = aws_route_table.public_route_table.id
}

// We will create NAT Gateways

resource "aws_eip" "nat_a" {
  domain = "vpc"
  
  tags = {
    Name = "nat-gateway-eip"
  }
}

resource "aws_nat_gateway" "nat_gw_A" {
  allocation_id = aws_eip.nat_a.id
  subnet_id     = aws_subnet.public_subnet_A.id

  tags = {
    Name = "gw NAT"
  }

  depends_on = [aws_internet_gateway.my-ig]
}

resource "aws_eip" "nat_b" {
  domain = "vpc"
  
  tags = {
    Name = "nat-gateway-eip"
  }
}

resource "aws_nat_gateway" "nat_gw_B" {
  allocation_id = aws_eip.nat_b.id
  subnet_id     = aws_subnet.public_subnet_B.id

  tags = {
    Name = "gw NAT"
  }
  depends_on = [aws_internet_gateway.my-ig]
}

resource "aws_route_table" "private_route_table_A" {
  vpc_id = aws_vpc.my_vpc.id 
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_A.id
  }
  tags = {
    Name = "priv_route_table_A"
  }
}

resource "aws_route_table_association" "private_route_table_asc_A" {
  subnet_id      = aws_subnet.private_subnet_A.id
  route_table_id = aws_route_table.private_route_table_A.id
}

resource "aws_route_table" "private_route_table_B" {
  vpc_id = aws_vpc.my_vpc.id 
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_B.id
  }
  tags = {
    Name = "priv_route_table_B"
  }
}

resource "aws_route_table_association" "private_route_table_asc_B" {
  subnet_id      = aws_subnet.private_subnet_B.id
  route_table_id = aws_route_table.private_route_table_B.id
}