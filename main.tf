# Modify Security group to allow DNS traffic from HCP HVN
resource "aws_security_group_rule" "hvn_traffic" {
  type              = "ingress"
  from_port         = -1
  to_port           = -1
  protocol          = -1
  security_group_id = data.terraform_remote_state.lab-domain-controller.outputs.dc_sg_id
  cidr_blocks       = [data.hcp_hvn.default_network.cidr_block]
  description       = "Allow all traffic from HCP HVN"

}

# Update AWS Route Tables to point to HCP HVN via Peering
resource "aws_route" "aws-lab-to-hcp" {
  for_each                  = toset(data.terraform_remote_state.aws-demo-network.outputs.pub_rt_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.hcp_hvn.default_network.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.peer.id
}

# Create HCP-AWS Network Peering
resource "hcp_aws_network_peering" "lab" {
  hvn_id          = data.hcp_hvn.default_network.hvn_id
  peering_id      = "lab-${var.AWS_REGION}"
  peer_vpc_id     = data.terraform_remote_state.aws-demo-network.outputs.vpc_id
  peer_account_id = data.aws_caller_identity.current.account_id
  peer_vpc_region = var.AWS_REGION
}

# Accept HCP-AWS Network Peering within AWS
resource "aws_vpc_peering_connection_accepter" "peer" {
  vpc_peering_connection_id = hcp_aws_network_peering.lab.provider_peering_id
  auto_accept               = true
}

# Create HVN Route to AWS Network
resource "hcp_hvn_route" "hcp-to-aws-lab" {
  hvn_link         = data.hcp_hvn.default_network.self_link
  hvn_route_id     = "hcp-to-aws-lab"
  destination_cidr = data.terraform_remote_state.aws-demo-network.outputs.vpc_cidr
  target_link      = hcp_aws_network_peering.lab.self_link
}

# Create HCP DNS Forwarding to Domain Controller in AWS
# resource "hcp_dns_forwarding" "lab" {
#   hvn_id            = data.hcp_hvn.default_network.hvn_id
#   dns_forwarding_id = replace(var.INTERNAL_DOMAIN, ".", "-")
#   peering_id        = hcp_aws_network_peering.lab.id
#   connection_type   = "hvn-peering"

#   forwarding_rule {
#     rule_id              = "hcp-to-aws-lab"
#     domain_name          = var.INTERNAL_DOMAIN
#     inbound_endpoint_ips = [data.terraform_remote_state.lab-domain-controller.outputs.dc_pvt_ip]
#   }
# }