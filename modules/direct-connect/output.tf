output "dx_gateway_id" {
  value = aws_dx_gateway.this.id
}

output "private_vif_id" {
  value = try(aws_dx_private_virtual_interface.this[0].id, null)
}

output "connection_id" {
  value = try(aws_dx_connection.this[0].id, null)
}