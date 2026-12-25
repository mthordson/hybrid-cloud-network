output "dc_router_public_ip" {
  description = "Public Elastic IP of the data center router"
  value       = aws_eip.dc_router.public_ip
}

output "dc_router_private_ip" {
  description = "Private IP of the data center router"
  value       = aws_instance.dc_router.private_ip
}

output "vpn_tunnel1_address" {
  description = "AWS public endpoint IP for VPN tunnel 1"
  value       = aws_vpn_connection.dc.tunnel1_address
}

output "vpn_tunnel2_address" {
  description = "AWS public endpoint IP for VPN tunnel 2"
  value       = aws_vpn_connection.dc.tunnel2_address
}

output "vpn_tunnel_psks" {
  description = "Pre-shared keys for tunnel 1 and tunnel 2"
  value = [
    aws_vpn_connection.dc.tunnel1_preshared_key, aws_vpn_connection.dc.tunnel2_preshared_key
  ]
  sensitive = true
}