output "jenkins_public_ip" {
  value = aws_instance.jenkins.public_ip
}

output "k3s_public_ip" {
  value = aws_instance.k3s.public_ip
}

output "rds_endpoint" {
  value = aws_db_instance.postgres.address
}

output "rds_database" {
  value = aws_db_instance.postgres.db_name
}
