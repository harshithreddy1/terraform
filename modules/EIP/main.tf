resource "aws_eip" "h-eip" {
  tags = {
    Name = var.eip
  }
}