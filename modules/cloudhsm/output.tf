output "cluster_id" {
  value = aws_cloudhsm_v2_cluster.this.cluster_id
}

output "cluster_state" {
  value = aws_cloudhsm_v2_cluster.this.cluster_state
}

output "cluster_endpoint" {
  value = aws_cloudhsm_v2_cluster.this.cluster_endpoint
}

output "security_group_id" {
  value = aws_security_group.cloudhsm.id
}