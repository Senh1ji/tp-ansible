output "ec2_public_ips" {
  description = "IPs publiques des 2 instances"
  value       = aws_instance.at-instance-web-hamza[*].public_ip
}

output "subnet_ids" {
  description = "IDs des 2 subnets publics"
  value       = aws_subnet.at-sn-public-hamza[*].id
}