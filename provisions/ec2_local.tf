# resource "aws_instance" "terraform" {
#   ami           = "ami-0220d79f3f480ecf5"
#   instance_type = "t3.micro"

#   tags = {
#     Name = "Balu"
#     Terraform = "true"
#   }

#   provisioner "local-exec" {
#     command = "echo ${self.private_ip} >> private_ips.txt"
#     on_failure = continue
#   }

#   provisioner "local-exec" {
#     command = "echo instance is destroying"
#     when = destroy
#   }
# }


