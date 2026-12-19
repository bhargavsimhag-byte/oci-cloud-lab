# Secure Cloud Infrastructure Automation

## Overview

Design and deployed segmented cloud networking
infrastructure on Oracle CLoud Infrastructure (OCI)
using Terraform and INfrastructure as Code (IaC).

## Technologies

- Oracle Cloud Infrastructure (OCI)
- Terraform (HCL)
- Ubuntu Linux
- Git
- SSH and RSA API authentication

## Architecture

```mermaid

flowchart TD
	Internet((Internet))
	subgraph VCN["VCN - 10.0.0.0/16"]
		IGW[Internet Gateway]
		NAT[NAT Gateway]
		Public[Public Subnet - 10.0.1.0/24]
		Private[Private Subnet - 10.0.2.0/24]
		IGW --- Public
		Private --> NAT
		Public -->|TCP 8443 - Intended application traffic| Private
	end
	Internet --- IGW
	NAT --> Internet
```

## Infrastructure and Components

- Virtual Clound Network (VCN)
- Public and private subnets
- Internet and NAT gateways
- Dedicated route tables
- Restrictive baseline security list
- Two network security groups
- Four stateful security rules

## Security Design

- Prohibited public IP assignment in the private subnet.
- Restricted inbound web access to TCP 443.
- Defined web-to-application access on TCP 8443.
- Permitted application-tier outbound HTTPS.
- Used stateful rules and NSG references.

## Deployment

Configure your own OCI API credentials and provide
the compartment ID and private key path through
Terraform variables.

```bash
cd infrastructure
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review all proposed resources and potential costs
before applying.

## Validation

Successfully deployed the network infrastructure
and confirmed that a subsequent Terraform plan
reported no configuration drift.

Workload connectivity testing is outside the
current network-only deployment scope.

## Troubleshooting

Resolved OCI API authentication, RSA key-format,
Terraform provider configuration, resource
dependency, and syntax errors.

## Security Practices

Private keys, credentials, Terraform state files,
and sensitive variable values are excluded from
version control.
