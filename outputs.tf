output "ec2_public_ip" {
  value = aws_instance.host.public_ip
}

output "ec2_public_dns" {
  value = aws_instance.host.public_dns
}

output "ecr_webapp_url" {
  value = aws_ecr_repository.webapp.repository_url
}

output "ecr_mysql_url" {
  value = aws_ecr_repository.mysql.repository_url
}
