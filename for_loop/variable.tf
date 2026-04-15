variable "instances" {
    default =  {
        mongdb = "t3.micro",
        cart = "t3.small"
    }
}


variable "domain_name" {
    default = "daws89s.fun"
  
}

variable "hostzone_id" {
    default = "Z0509026150WVAAHWU7IF"
  
}

