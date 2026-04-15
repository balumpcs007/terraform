# output "ami_id" {
#     value = data.aws_ami.joindevops.id
  
# }

output "instance_id" {
    value = data.aws_instance.Balu.instance_type
  
}