resource "aws_route53_record" "www" {
  for_each = aws_instance.terraform
  zone_id = "${var.hostzone_id}"
  name    = "${each.key}.${var.domain_name}" # cart.daws89s.fun
  type    = "A"
  ttl     = "1"
  records = [each.value.private_ip]
  allow_overwrite = true
}