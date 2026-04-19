resource "aws_instance" "terraform" {
  ami           = local.ami_id
  vpc_security_group_ids = [aws_security_group.allow_all.id]
  instance_type = local.instance_type

  tags = local.ec2_tags
}

# security groups
resource "aws_security_group" "allow_all" {
  name        = "${local.comman_name}-allow_all"
  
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