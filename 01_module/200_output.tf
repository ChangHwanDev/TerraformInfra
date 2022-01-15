output "alb_dns_name" {
  value = aws_lb.explorer_lb.dns_name
}

output "nlb_dns_name" {
  value = aws_lb.explorer_nlb.dns_name
}

output "bastion_public_ip" {
  value = aws_eip.explorer_bastion_eip.public_ip
}

output "db_endpoint" {
  value = aws_db_instance.explorer_db.address
}
