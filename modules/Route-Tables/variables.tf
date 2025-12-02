variable "public_route_cidr" {
    description = "public-route-table-cidr"
    type = string
}

variable "public_route_tag" {
    description = "public-route-table-tag"
    type = string
}

# Public Route Table varibales

variable "private_route_cidr" {
    description = "private-route-table-cidr"
    type = string
}

variable "private_route_tag" {
    description = "private-route-table-tag"
    type = string
}

# vpc variables

variable "vpc_input" {
  description = "this is vpc id"
}

# IGW variables

variable "IGW_input"{
    description = "this is IGW"
}

# NAT variables

variable "NAT_input" {
}

# public subnet variable

variable "public_sub_input" {
}

# private subnet variable

variable "private_sub_input" {
}