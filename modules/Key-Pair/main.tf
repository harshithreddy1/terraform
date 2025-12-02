resource "aws_key_pair" "key" {
  key_name   = var.Key_name
  public_key = var.public-key
}