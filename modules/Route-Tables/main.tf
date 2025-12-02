resource"aws_route_table" "h-public" {
  vpc_id = var.vpc_input
  route {
    cidr_block = var.public_route_cidr
    gateway_id = var.IGW_input
  }
  tags = {
    Name = var.public_route_tag
  }
}  

resource "aws_route_table" "h-private" {
  vpc_id = var.vpc_input
  route {
    cidr_block = var.private_route_cidr
    gateway_id = var.NAT_input
  }
  tags = {
    Name = var.private_route_tag
  }
}

# Attaching Public Subnets to Public Route Table 

resource "aws_route_table_association" "public" {
  subnet_id      = var.public_sub_input
  route_table_id = aws_route_table.h-public.id
}

# Attaching Private Subnets to Private Route Table 

resource "aws_route_table_association" "private" {
  subnet_id      = var.private_sub_input
  route_table_id = aws_route_table.h-private.id
}