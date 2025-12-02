variable "pub_ami_id" {
    description = "ami_id"
    type = string
}

variable "Pub_instance_type" {
    description = "Pub_instance_type"
    type = string
}

variable "SG_input" {
    type = list(string)
}

variable "pub_sub_input" {
}

variable "pub_associate_public_ip_address" {
    description = "pub_associate_public_ip_address"
    type = bool
}

variable "pub_EC2_name" {
    description = "pub_EC2_name"
    type = string
}

variable "Key_pair_input" {
}

# Private EC2 Instance Variables

variable "pvt_ami_id" {
    description = "pvt_ami_id"
    type = string
}

variable "Pvt_instance_type" {
    description = "Pvt_instance_type"
    type = string
}

variable "pvt_associate_public_ip_address" {
    description = "pvt_associate_public_ip_address"
    type = bool
}

variable "pvt_EC2_name" {
    description = "pvt_EC2_name"
    type = string
}

variable "pvt_sub_input" {
}