variable "ami_id"{
    default = "ami-0220d79f3f480ecf5"
}

variable "instance_type"{
    default = "t3.micro"
}

variable "tags" {
    default = {
    Name = "Balu"
    Terraform = "true"
    }
}

variable "sg_name" {
    default = "allow_all"
}

variable "egress_from_port" {
    default = "0"
  
}

variable "egress_to_port" {
    default = "0"
  
}

variable "cidr_blocks" {
    default = ["0.0.0.0/0"]
  
}

variable "ingress_from_port" {
    default = "0"
  
}

variable "ingress_to_port" {
    default = "0"
  
}