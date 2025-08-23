output "id" {
  description = "RDS instance ID."
  value       = aws_db_instance.this.id
}

output "arn" {
  description = "RDS instance ARN."
  value       = aws_db_instance.this.arn
}

output "endpoint" {
  description = "Connection endpoint."
  value       = aws_db_instance.this.endpoint
}

output "address" {
  description = "DNS address."
  value       = aws_db_instance.this.address
}

output "port" {
  description = "Port."
  value       = aws_db_instance.this.port
}

output "db_subnet_group_name" {
  description = "DB subnet group name in use."
  value       = aws_db_instance.this.db_subnet_group_name
}
