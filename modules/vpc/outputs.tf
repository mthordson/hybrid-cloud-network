
output "vpc_id" {
  description = "ID of the spoke VPC"
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "CIDR block of the spoke VPC"
  value       = aws_vpc.this.cidr_block
}

output "tgw_subnet_ids" {
  description = "List of Transit Gateway subnet IDs across both AZs"
  value       = [aws_subnet.tgw_a.id, aws_subnet.tgw_b.id]
}

output "workload_route_table_id" {
  description = "ID of the workload route table"
  value       = aws_route_table.workload.id
}

output "workload_subnet_a_id" {
  description = "Workload subnet ID in AZ-A (for test instances)"
  value       = aws_subnet.workload_a.id
}