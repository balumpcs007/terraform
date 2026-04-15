resource "aws_route53_record" "www" {
    count = 2
  zone_id = var.hostzone_id
  name    = "${var.instamces[count.index]}.${var.domain_name}" # cart.daws89.fun
  type    = "A"
  ttl     = "1"
  records = [aws_instance.terraform[count.index].private_ip]
  allow_overwrite = true
}