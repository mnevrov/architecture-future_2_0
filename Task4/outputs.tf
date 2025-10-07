output "vpc_id" {
  value       = aws_vpc.main.id
  description = "VPC ID"
}

output "public_subnet_ids" {
  value       = [for k, s in aws_subnet.public : s.id]
  description = "Public subnet IDs"
}

output "private_subnet_ids" {
  value       = [for k, s in aws_subnet.private : s.id]
  description = "Private subnet IDs"
}

output "bastion_public_ip" {
  value       = aws_instance.bastion.public_ip
  description = "Bastion public IP"
}

output "nat_gateway_eip" {
  value       = aws_eip.nat.public_ip
  description = "NAT EIP"
}

output "rds_endpoint" {
  value       = aws_db_instance.postgres.address
  description = "RDS Postgres endpoint"
}

output "s3_bucket_arn" {
  value       = aws_s3_bucket.data.arn
  description = "S3 bucket ARN"
}
