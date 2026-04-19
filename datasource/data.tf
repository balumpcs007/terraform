# data "aws_ami" "joindevops" {
#   most_recent = true
#   owners      = ["973714476881"]

#   filter {
#     name   = "root-device-type"
#     values = ["ebs"]
#   }

#   filter {
#     name   = "name"
#     values = ["Redhat-9-DevOps-Practic*"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
# }

data "aws_instance" "Balu" {
  instance_id = "i-036a6f14e45576316"
}
