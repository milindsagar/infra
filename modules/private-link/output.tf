output "endpoint_service_name" {
  value = try(aws_vpc_endpoint_service.this[0].service_name, null)
}

output "endpoint_service_id" {
  value = try(aws_vpc_endpoint_service.this[0].id, null)
}

output "interface_endpoint_id" {
  value = try(aws_vpc_endpoint.this[0].id, null)
}

output "interface_endpoint_dns" {
  value = try(aws_vpc_endpoint.this[0].dns_entry, null)
}