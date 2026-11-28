<<<<<<< HEAD
# Azure VM Scale Set Web Tier (Terraform)

Terraform configuration for a small Linux web tier on Microsoft Azure. It creates a resource group, virtual network and subnets, a public Standard Load Balancer, and an **orchestrated VM Scale Set (VMSS)** with two Ubuntu instances. The VMSS instances run Apache and PHP and serve HTTP traffic through the load balancer.

![Azure VM Scale Set architecture](azure-vmss-architecture.svg)

## Architecture

- **Region:** East Asia (`eastasia`)
- **Resource group:** `rg-tf-project01`
- **Virtual network:** `vnet_tf_project01-eastasia`, address space `10.2.0.0/16`
- **Subnet 1:** `10.2.1.0/26`; hosts the VMSS and has the NSG association
- **Subnet 2:** `10.2.2.0/26`; created for future use
- **Compute:** `vmss-project01`, orchestrated VMSS, `Standard_D2s_v4`, Ubuntu 20.04 Gen2, initially 2 instances in zone 1
- **Inbound web traffic:** Static public IP → Standard Load Balancer → backend pool → VMSS instances on TCP 80
- **Health check:** HTTP probe on `/`, every 10 seconds
- **Autoscale setting:** enabled, with capacity configured from 1 to 4 and default 2
- **Instance bootstrap:** `user-data.sh` installs Apache, PHP, related packages, and downloads the sample PHP page

The detailed architecture image is in [`azure-vmss-architecture.svg`](azure-vmss-architecture.svg).

## Files

| File | Purpose |
|---|---|
| `main.tf` | Resource group, generated SSH key, VM Scale Set, outputs |
| `provider.tf` | AzureRM provider configuration and current-client data source |
| `variable.tf` | Subscription, region, network, subnet, NSG, and route table defaults |
| `vnet.tf` | VNet, subnets, NSG and association, public IP, load balancer, backend pool, rule, probe, SSH NAT rule, and NAT Gateway resources |
| `autoscale.tf` | VMSS autoscale setting and capacity bounds |
| `backend.tf` | Azure Blob Storage remote state backend settings |
| `user-data.sh` | Web server installation and sample page setup |
| `.terraform.lock.hcl` | Locked Terraform provider selections |

## Prerequisites

- Terraform CLI installed
- Azure CLI installed and signed in (`az login`), or Azure credentials provided through the standard `ARM_*` environment variables
- Azure permissions to create the listed resources
- The remote state storage resources configured in `backend.tf` must already exist: resource group `tfstate-storage-rg`, storage account `shterraformstate01`, and container `tfstate`

## Initialize, review, and deploy

Run these commands from this directory:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

Review the plan before applying. `terraform apply` creates billable Azure resources. To remove resources managed by this configuration:

```bash
terraform destroy
```

## Configuration

Defaults are in `variable.tf`. Override them with a `terraform.tfvars` file or command-line `-var` options. Do not commit secret values or credentials. Keep `.terraform/`, state files, plan files, and secret variable files out of Git; commit `.terraform.lock.hcl` so provider selections remain consistent.

## Security and operational notes

- `main.tf` generates an SSH private key and exposes it as a **sensitive Terraform output**. Terraform state still contains sensitive values; protect the Azure storage account, enable appropriate state access controls, and never commit state or share the private key output.
- The NSG allows inbound SSH (TCP 22), HTTP (TCP 80), and HTTPS (TCP 443) from `*`. Restrict SSH to trusted source IP ranges and confirm HTTPS is configured on the instances before relying on it.
- `vnet.tf` creates a NAT Gateway and associates a public IP with it. No subnet-to-NAT-Gateway association is present in the current files, so the gateway is not yet attached to subnet 1 for outbound traffic.
- The autoscale setting currently defines capacity limits but no metric-based scale rules.
- `user-data.sh` downloads the sample PHP application from GitHub during provisioning; instances need outbound connectivity for package and application downloads.
- Review `backend.tf` values and confirm the state storage account belongs to the intended subscription and environment before initializing.

## Outputs

- `pet_name`: generated DNS label suffix used by the load balancer public IP
- `vmss_private_key`: generated SSH private key (marked sensitive; use carefully)

Use `terraform output` to inspect outputs. Avoid printing or storing the private key in logs or shared terminals.
=======
# terraform_projects
azure terraform
>>>>>>> f869b66e59ae022f9749989397258a805e9c790e
