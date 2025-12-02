resource "aws_internet_gateway" "a" {
  vpc_id = var.vpc_input

  tags = {
    Name = var.IGW
  }
}