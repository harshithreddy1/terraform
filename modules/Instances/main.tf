resource "aws_instance" "web" {
  ami           = var.pub_ami_id
  instance_type = var.Pub_instance_type
  vpc_security_group_ids = var.SG_input
  subnet_id = var.pub_sub_input
  key_name = var.Key_pair_input
  associate_public_ip_address = var.pub_associate_public_ip_address
  tags = {
    Name = var.pub_EC2_name
  }
}


resource "aws_instance" "instance" {
  ami           = var.pvt_ami_id
  instance_type = var.Pvt_instance_type
  vpc_security_group_ids = var.SG_input
  subnet_id = var.pvt_sub_input
  key_name = var.Key_pair_input
  associate_public_ip_address = var.pvt_associate_public_ip_address
  tags = {
    Name = var.pvt_EC2_name
  }
}