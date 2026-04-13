resource "aws_instance" "terraform" {
  ami           = var.ami_id
  vpc_security_group_ids = [aws_security_group.allow_all.id]
  instance_type = var.instance_type

  tags = var.tags
}

# security groups
resource "aws_security_group" "allow_all" {
  name        = var.sg_name
  
egress {
    from_port        = var.egress_from_port
    to_port          = var.egress_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
  }
ingress {
    from_port        = var.ingress_from_port
    to_port          = var.egress_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
  }
  tags = var.tags
}