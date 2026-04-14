# BytePlusCC Terraform Sample

This repository is a sample Terraform project for provisioning BytePlus infrastructure with the `byteplus-sdk/bytepluscc` provider.

It creates a basic VKE environment including networking, a managed Kubernetes cluster, a worker node pool, and several common add-ons.

## What This Sample Creates

- A VPC
- Two subnets across two availability zones
- A public NAT gateway
- An EIP and SNAT rule for outbound access
- An ECS key pair for worker node login
- A VKE cluster
- A VKE node pool
- VKE add-ons:
  - `csi-ebs`
  - `csi-nas`

## Repository Layout

- `providers.tf`: Terraform and provider configuration
- `variables.tf`: Input variables
- `terraform.tfvars`: Sample variable values
- `main.tf`: Shared resources such as the ECS key pair
- `vpc.tf`: Networking resources
- `vke.tf`: VKE cluster, node pool, and add-ons
- `outputs.tf`: Useful outputs after apply
- `deployments/`: Example Kubernetes manifests for testing after the cluster is ready

## Prerequisites

- Terraform `1.0.7` or later
- A BytePlus account with permission to create VPC, NAT, EIP, ECS, and VKE resources
- Valid credentials for the `bytepluscc` provider

## Provider

This sample uses:

```hcl
terraform {
  required_providers {
    bytepluscc = {
      source  = "byteplus-sdk/bytepluscc"
      version = "0.0.27"
    }
  }
}
```

The `bytepluscc` provider supports multiple authentication methods, including inline credentials, profile-based authentication, and environment variables.

Recommended environment variables:

```bash
export BYTEPLUS_ACCESS_KEY="your-ak"
export BYTEPLUS_SECRET_KEY="your-sk"
export BYTEPLUS_REGION="ap-southeast-3"
```

## Configuration

The sample input values are defined in `terraform.tfvars`.

Important variables:

- `region`: BytePlus region
- `zone_1a`, `zone_1b`: availability zones for the subnets
- `name_prefix`: naming prefix for created resources
- `kubernetes_version`: target VKE Kubernetes version
- `node_instance_type`: worker node instance type
- `node_image_id`: optional node image ID

If your environment requires a specific worker image, set:

```hcl
node_image_id = "image-xxxxxxxx"
```

If `node_image_id` is left as `null`, BytePlus may select a default image depending on service behavior and region support.

## Deploy

Initialize the working directory:

```bash
terraform init
```

Review the execution plan:

```bash
terraform plan
```

Create the infrastructure:

```bash
terraform apply
```

Destroy the infrastructure when no longer needed:

```bash
terraform destroy
```

## Outputs

After `terraform apply`, the sample outputs values such as:

- VPC ID
- Subnet IDs
- NAT gateway ID
- NAT EIP
- Key pair name
- VKE cluster ID
- VKE node pool ID

Check them with:

```bash
terraform output
```

## Accessing The Cluster

This sample does not currently generate kubeconfig directly through a `bytepluscc` resource.

After the cluster is created, retrieve kubeconfig through the BytePlus console or another supported BytePlus CLI/API workflow, then verify access:

```bash
kubectl get nodes
kubectl get pods -A
```

## Example Kubernetes Workloads

The `deployments/` directory contains example manifests you can apply after the cluster is ready:

- `nginx.yaml`: simple nginx deployment and service
- `troubleshoot.yaml`: troubleshooting pod
- `alb.yaml`: ingress/ALB example

Example:

```bash
kubectl apply -f deployments/nginx.yaml
kubectl apply -f deployments/troubleshoot.yaml
```

## Notes

- This sample is intended as a starting point and can be extended with additional VKE add-ons, security groups, load balancers, or storage configuration.
- Some add-ons may require specific versions or custom configuration depending on account, region, or service defaults.
- Review resource sizes, bandwidth, and cluster settings before using this sample in production.
