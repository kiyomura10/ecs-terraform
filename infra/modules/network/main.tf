resource "aws_vpc" "ecs_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${var.env}-vpc-01"
  }

}


resource "aws_subnet" "public_subnet_ingress_1a" {
  vpc_id                  = aws_vpc.ecs_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-northeast-1a"

  tags = {
    Name = "${var.env}-public-subnet-ingress-1a"
  }


}

resource "aws_subnet" "public_subnet_ingress_1c" {
  vpc_id                  = aws_vpc.ecs_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-northeast-1c"
  tags = {
    Name = "${var.env}-public-subnet-ingress-1c"
  }


}

resource "aws_subnet" "private_subnet_container_1a" {
  vpc_id            = aws_vpc.ecs_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "ap-northeast-1a"
  tags = {
    Name = "${var.env}-private-subnet-container-1a"
  }
  
}

resource "aws_subnet" "private_subnet_container_1c" {
  vpc_id            = aws_vpc.ecs_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "ap-northeast-1c"
  tags = {
    Name = "${var.env}-private-subnet-container-1c"
  }

}

resource "aws_subnet" "private_subnet_db_1a" {
  vpc_id            = aws_vpc.ecs_vpc.id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "ap-northeast-1a"
  tags = {
    Name = "${var.env}-private-subnet-db-1a"
  }

}

resource "aws_subnet" "private_subnet_db_1c" {
  vpc_id            = aws_vpc.ecs_vpc.id
  cidr_block        = "10.0.6.0/24"
  availability_zone = "ap-northeast-1c"
  tags = {
    Name = "${var.env}-private-subnet-db-1c"
  }

}

resource "aws_internet_gateway" "ecs_igw" {
  vpc_id = aws_vpc.ecs_vpc.id
  tags = {
    Name = "${var.env}-igw-01"
  }
}

resource "aws_route_table" "ecs_route_table" {
  vpc_id = aws_vpc.ecs_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ecs_igw.id
  }
  tags = {
    Name = "${var.env}-route-table-01"
  }
}

resource "aws_route_table_association" "az1a_route" {
  subnet_id      = aws_subnet.public_subnet_ingress_1a.id
  route_table_id = aws_route_table.ecs_route_table.id
  
}

resource "aws_route_table_association" "az1c_route" {
  subnet_id      = aws_subnet.public_subnet_ingress_1c.id
  route_table_id = aws_route_table.ecs_route_table.id
}
