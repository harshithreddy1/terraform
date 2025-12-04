# vpc variables

variable "vpc_cidr_block" {
    description = "vpc-cidr-block"
    type = string
}

variable "vpc_tenancy" {
    description = "vpc-tenancy"
    type = string
}

variable "vpc_tag" {
    description = "vpc-tag-name"
    type = string
}

# public subnet variables 

variable "pub_subnet_cidr_block" {
    description = "subnet-cidr-block"
    type = string
}

variable "pub_subent_tag" {
    description = "subnet-tag-name"
    type = string
}

# private subnet variables

variable "pvt_subnet_cidr_block" {
    description = "pvt-subnet-cidr-block"
    type = string
}

variable "pvt_tag" {
    description = "pvt-tag-name"
    type = string
}

# IGW variables

variable "IGW" {
    description = "IGW"
    type = string
}

# Public Route Table varibales

variable "public_route_cidr" {
    description = "public-route-table-cidr"
    type = string
}

variable "public_route_tag" {
    description = "public-route-table-tag"
    type = string
}

# Private Route Table varibales

variable "private_route_cidr" {
    description = "private-route-table-cidr"
    type = string
}

variable "private_route_tag" {
    description = "private-route-table-tag"
    type = string
}

# eip Variables

variable "eip" {
    description = "eip"
    type = string
}

# NAT Gateway Varibales

variable "NAT"{
    description = "NAT"
    type = string
}

# Key Pair Variables

variable "Key_name" {
    description = "key-pair-name"
    type = string
}

variable "public-key" {
    description = "public_key"
    type = string
}

# security Group Variables

variable "Security_group_name" {
    description = "Security_group_name"
    type = string
}

variable "Security_group_tag_name" {
    description = "Security_group_tag_name"
    type = string
}

# Public EC2 Instance Variables

variable "pub_ami_id" {
    description = "ami_id"
    type = string
}

variable "Pub_instance_type" {
    description = "Pub_instance_type"
    type = string
}

variable "pub_associate_public_ip_address" {
    description = "pub_associate_public_ip_address"
    type = bool
}

variable "pub_EC2_name" {
    description = "pub_EC2_name"
    type = string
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