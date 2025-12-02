resource "aws_security_group" "h-sg" {
  name        = var.Security_group_name
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = var.vpc_input

  tags = {
    Name = var.Security_group_tag_name
  }
  ingress {
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"           # -1 means allowing all protocols
    cidr_blocks      = ["0.0.0.0/0"]
  }
}
