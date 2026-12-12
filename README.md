# hybrid-cloud-network
Hybrid AWS network in Terraform: Transit Gateway hub-and-spoke, segmented VPCs, centralized egress, Site-to-Site VPN with BGP

## IP Plan
| VPC | CIDR |
|---|---|
| Egress | 10.0.0.0/16 |
| Shared Services | 10.10.0.0/16 |
| Prod | 10.20.0.0/16 |
| Dev | 10.30.0.0/16 |
| Data Center (Simulated) | 172.16.0.0/16 |

### Subnet CIDR Allocation
| VPC | Subnet | AZ | CIDR |
|---|---|---|---|
| Prod | prod-workload-a | us-east-1a | 10.20.10.0/24 |
| Prod | prod-workload-b | us-east-1b | 10.20.20.0/24 |
| Prod | prod-tgw-a | us-east-1a | 10.20.110.0/28 |
| Prod | prod-tgw-b | us-east-1b | 10.20.120.0/28 |
| Shared Services | shared-workload-a | us-east-1a | 10.10.10.0/24 |
| Shared Services | shared-workload-b | us-east-1b | 10.10.20.0/24 |
| Shared Services | shared-tgw-a | us-east-1a | 10.10.110.0/28 |
| Shared Services | shared-tgw-b | us-east-1b | 10.10.120.0/28 |
| Dev | dev-workload-a | us-east-1a | 10.30.10.0/24 |
| Dev | dev-workload-b | us-east-1b | 10.30.20.0/24 |
| Dev | dev-tgw-a | us-east-1a | 10.30.110.0/28 |
| Dev | dev-tgw-b | us-east-1b | 10.30.120.0/28 |
| Egress | egress-public-a | us-east-1a | 10.0.10.0/24 |
| Egress | egress-public-b | us-east-1b | 10.0.20.0/24 |
| Egress | egress-tgw-a | us-east-1a | 10.0.110.0/28 |
| Egress | egress-tgw-b | us-east-1b | 10.0.120.0/28 |
| Data Center | dc-public-router | us-east-1a | 172.16.10.0/24 |
| Data Center | dc-private-server | us-east-1a | 172.16.20.0/24 |