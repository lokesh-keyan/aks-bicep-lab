# Lab ACR deployment plan

Status: Ready for Validation

## Goal

Reproduce the refactor branch's authenticated ACR image-pull flow in the personal AKS Bicep lab. Keep the registry lifecycle separate from the cluster.

## Design

- Deploy Standard ACR in `rg-aks-bicep-lab-shared` using a standalone Bicep template and `.bicepparam`. Target West US 2 in the lab subscription, subject to context confirmation.
- Mirror the refactor's public endpoint for this lab comparison, with the admin account and anonymous pulls disabled.
- Use RBAC + ABAC repository permissions. Give the lab cluster's kubelet managed identity read access to the test repository. Keep that assignment separate from registry creation and out of the customer cluster contract.
- Use the globally available name checked in Cloud Shell. Name availability is not a reservation.

## Steps

- Confirm subscription and region, and approve the deployment plan.
- Add and compile the registry template and its parameter file.
- Preview the shared resource group, registry, and access changes before deployment.
- After deployment approval, deploy the registry, publish a test image, and verify the workload pool can pull it using the kubelet identity.
- Review cleanup and ongoing charges for the shared registry independently of the cluster.
