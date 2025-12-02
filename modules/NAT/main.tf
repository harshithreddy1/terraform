resource "aws_nat_gateway" "nat" {
  allocation_id = var.eip_input
  subnet_id     = var.pub_sub_input
  tags = {
    Name = var.NAT
  }
}
