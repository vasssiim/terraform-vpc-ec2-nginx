
resource "aws_vpc" "myvpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "myvpc"
    }
}

resource "aws_subnet" "my_subnet_public" {
    vpc_id            = aws_vpc.myvpc.id
    cidr_block        = "10.0.1.0/24"
    availability_zone = "eu-north-1a"
    tags = {
      Name = "my_subnet_public" 
    }
}

resource "aws_subnet" "my_subnet_private" {
    vpc_id            = aws_vpc.myvpc.id
    cidr_block        = "10.0.2.0/24"
    availability_zone = "eu-north-1b"
    tags = {
      Name = "my_subnet_private"    
    }
}

resource "aws_internet_gateway" "my-aws_internet_gateway" {
  vpc_id = aws_vpc.myvpc.id
  tags = {
    Name = "my-aws_internet_gateway"
    }
}

resource "aws_route_table" "name" {
  vpc_id = aws_vpc.myvpc.id

  route { 
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my-aws_internet_gateway.id
  }
}

resource "aws_route_table_association" "name" {
  route_table_id = aws_route_table.name.id
  subnet_id = aws_subnet.my_subnet_public.id
}