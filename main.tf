# vpc module

module "vpc" {
    source = "./modules/vpc"
    vpc_cidr_block = var.vpc_cidr_block
    vpc_tenancy = var.vpc_tenancy
    vpc_tag = var.vpc_tag
}

# subnets module

module "subnets" {
    source = "./modules/subnets"
    vpc_input = module.vpc.vpc_output
    pub_subnet_cidr_block = var.pub_subnet_cidr_block
    pub_subent_tag = var.pub_subent_tag
    pvt_subnet_cidr_block = var.pvt_subnet_cidr_block
    pvt_tag = var.pvt_tag
}

# IGW module

module "IGW" {
    source = "./modules/IGW"
    vpc_input = module.vpc.vpc_output
    IGW = var.IGW
}

# eip module

module "eip" {
    source = "./modules/EIP" 
    eip = var.eip   
}

# NAT module

module "NAT" {
    source = "./modules/NAT"
    vpc_input = module.vpc.vpc_output
    eip_input = module.eip.EIP_output
    pub_sub_input = module.subnets.pub_subnet_id_output
    NAT = var.NAT

}
# Route-Table module

module "Route-Table" {
    source = "./modules/Route-Tables"
    vpc_input = module.vpc.vpc_output
    IGW_input = module.IGW.IGW_output
    public_sub_input = module.subnets.pub_subnet_id_output
    public_route_cidr = var.public_route_cidr
    public_route_tag = var.public_route_tag
    NAT_input = module.NAT.NAT_output
    private_sub_input = module.subnets.pvt_subnet_id_output
    private_route_cidr = var.private_route_cidr
    private_route_tag = var.private_route_tag
}

# Security-Group module

module "security_group" {
    source = "./modules/Security-Groups"
    vpc_input = module.vpc.vpc_output
    Security_group_name = var.Security_group_name
    Security_group_tag_name = var.Security_group_tag_name
}

# key-pair module 

module "key-pair" {
    source = "./modules/Key-Pair"
    Key_name = var.Key_name
    public-key = var.public-key
}

# Instances module

module "ec2-instance" {
    source = "./modules/Instances"
    pub_ami_id = var.pub_ami_id
    Pub_instance_type = var.Pub_instance_type
    SG_input = [module.security_group.SG_output]
    pub_sub_input = module.subnets.pub_subnet_id_output
    pub_associate_public_ip_address = var.pub_associate_public_ip_address
    pub_EC2_name = var.pub_EC2_name
    Key_pair_input = module.key-pair.Key_Pair_output
    pvt_ami_id = var.pvt_ami_id
    Pvt_instance_type = var.Pvt_instance_type
    pvt_associate_public_ip_address = var.pvt_associate_public_ip_address
    pvt_EC2_name = var.pvt_EC2_name
    pvt_sub_input = module.subnets.pvt_subnet_id_output
}