# Reusable Terraform vSphere Linux VM Module

A reusable Terraform module for provisioning Linux VMs on VMware vSphere. It supports configurable CPU, memory, network and static IP, datastore, resource pool, role and environment metadata, and an optional additional data disk.

## Deployed example

| VM | Role | vCPU | Memory | IP | Additional disk |
|---|---|---:|---:|---|---:|
| `tf-web01` | Web | 2 | 2 GB | 192.168.1.131 | — |
| `tf-app01` | Application | 4 | 8 GB | 192.168.1.132 | — |
| `tf-db01` | Database | 4 | 8 GB | 192.168.1.133 | 50 GB |

## Validation

- Successful deployment time: 157 seconds
- Final Terraform plan: No changes
- Guest checks confirmed CPU, memory, IP, VMware Tools, and disks
- `tf-db01` has a separate 50 GB disk

## Repository layout

- `modules/linux-vm/` — reusable module
- `examples/three-tier/` — provider configuration and example usage
- `evidence/` — deployment outputs and vCenter screenshots

For this lab, deployment targeted the physical ESXi host and datastore that could access the source template. A cluster deployment requires the template and destination datastore to be accessible to the cluster hosts.