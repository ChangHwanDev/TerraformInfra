output "alb_dns_name" {
  description = "서비스 접속 주소"
  value       = module.stage.alb_dns_name
}

output "nlb_dns_name" {
  description = "Ansible nlb_dns 변수에 사용"
  value       = module.stage.nlb_dns_name
}

output "bastion_public_ip" {
  value = module.stage.bastion_public_ip
}

output "db_endpoint" {
  description = "Ansible db_endpoint 변수에 사용"
  value       = module.stage.db_endpoint
}
