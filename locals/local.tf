locals {
  instance_type = "t3.small"
  comman_name = "${var.project}-${var.environment}"
  ami_id = data.aws_ami.joindevops.id
  ec2_tags = merge(
    var.comman_tags,
    {
      Name = "${local.comman_name}-local-demo"
    }
  )
}