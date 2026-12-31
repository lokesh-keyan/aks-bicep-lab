# Lab ACR deployment plan

Status: Validated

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

## 7. Validation Proof

The `validate-deployment.ps1` preflight ran these checks against the subscription-scoped ACR wrapper in `westus2`. In the commands below, `<compiled-parameters.json>` represents the temporary ARM parameter file compiled from `src\config\acr.bicepparam`.

- **Bicep build passed:** `az bicep build --file .\src\shared\main.bicep`.
- **ARM validation passed:** `az deployment sub validate --location westus2 --template-file .\src\shared\main.bicep --parameters "<compiled-parameters.json>"`.
- **What-if passed:** `az deployment sub what-if --location westus2 --template-file .\src\shared\main.bicep --parameters "<compiled-parameters.json>"`. The preview showed two creates: the shared resource group and Standard ACR. No AKS changes.
- ASC Default shows Audit as the default effect for both ACR networking policies. The effective assignment values weren’t checked.
- **Static role review:** The registry template creates no role assignments. AKS kubelet pull access will be granted separately after the registry exists.
