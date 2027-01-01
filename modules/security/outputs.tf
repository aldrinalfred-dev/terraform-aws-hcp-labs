output "management_security_group_id" {
  description = "ID of the management security group"
  value       = aws_security_group.management.id
}

output "internal_security_group_id" {
  description = "ID of the internal security group"
  value       = aws_security_group.internal.id
}