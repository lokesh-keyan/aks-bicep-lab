# AKS Bicep Lab

A hands-on lab for provisioning and updating an AKS cluster in West US 2 using Bicep templates. GitHub Actions compiles the templates into ARM JSON, and a separately triggered release deploys that artifact using settings from `lab.bicepparam`.

## Configure the cluster

Edit `src/config/lab.bicepparam`. The typed contract lives in `src/contracts/cluster-config.bicep`; its rules are compiled into `main.json`, so customers don't need the Bicep source.

| Setting | Accepted values |
| --- | --- |
| `schemaVersion` | `1` |
| `kubernetesVersion` | A Kubernetes version supported by AKS for the target cluster |
| `systemNodeVmSize` | `Standard_D4ds_v5` or `Standard_D8ds_v5`, subject to Azure availability |
| `systemNodeCount` | Optional; defaults to `2` |
| `workloadPool.nodeCount` | `1` or `2` when `workloadPool` is included |

Omit `workloadPool` to skip creating a workload pool. Removing it later does **not** delete a pool already created by an incremental deployment. The release controls location; networking and identity settings stay in the template.

## Build and release

1. Push to `main`. **Build Bicep** compiles `src/main.bicep` and publishes `main.json` in the `arm-template` artifact.
2. Run **Release lab** manually with the ID of the successful build whose template matches your config. Release compiles `lab.bicepparam` against that artifact, validates the generated parameters, then deploys to Azure. A successful build alone does not deploy anything.
