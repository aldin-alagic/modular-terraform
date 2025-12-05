output "id" {
  description = "Instance ID."
  value       = aws_instance.this.id
}

output "arn" {
  description = "Instance ARN."
  value       = aws_instance.this.arn
}

output "availability_zone" {
  description = "AZ where the instance is running."
  value       = aws_instance.this.availability_zone
}

output "private_ip" {
  description = "Private IP address."
  value       = aws_instance.this.private_ip
}

output "public_ip" {
  description = "Public IP address, if assigned."
  value       = aws_instance.this.public_ip
}

output "public_dns" {
  description = "Public DNS name, if assigned."
  value       = aws_instance.this.public_dns
}

output "primary_network_interface_id" {
  description = "ID of the primary network interface."
  value       = aws_instance.this.primary_network_interface_id
}
