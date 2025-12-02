resource "aws_subnet" "h-public" {
  vpc_id     = var.vpc_input
  cidr_block = var.pub_subnet_cidr_block

  tags = {
    Name = var.pub_subent_tag
  }
}


resource "aws_subnet" "h-private" {
  vpc_id     = var.vpc_input
  cidr_block = var.pvt_subnet_cidr_block

  tags = {
    Name = var.pvt_tag
  }
}
