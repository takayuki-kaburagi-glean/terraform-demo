# 出力値

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "alb_dns_name" {
  description = "Application Load BalancerのDNS名"
  value       = aws_lb.main.dns_name
}

output "alb_url" {
  description = "Application Load BalancerのURL"
  value       = "http://${aws_lb.main.dns_name}"
}

output "app_server_ids" {
  description = "App層のEC2インスタンスID"
  value       = aws_instance.app[*].id
}

output "app_server_private_ips" {
  description = "App層のEC2インスタンスのプライベートIPアドレス"
  value       = aws_instance.app[*].private_ip
}

output "rds_endpoint" {
  description = "RDSインスタンスのエンドポイント"
  value       = aws_db_instance.main.endpoint
}

output "rds_database_name" {
  description = "RDSデータベース名"
  value       = aws_db_instance.main.db_name
}

output "public_subnet_ids" {
  description = "パブリックサブネットID"
  value       = aws_subnet.public[*].id
}

output "private_app_subnet_ids" {
  description = "プライベートサブネット（App層）ID"
  value       = aws_subnet.private_app[*].id
}

output "private_db_subnet_ids" {
  description = "プライベートサブネット（DB層）ID"
  value       = aws_subnet.private_db[*].id
}

