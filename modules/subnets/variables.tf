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

variable "vpc_input" {
  description = "thus is vpc id"
}
