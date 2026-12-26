using '../../main.json'

param location = readEnvironmentVariable('LAB_DEPLOYMENT_LOCATION')
param clusterConfig = {
  schemaVersion: 1
  kubernetesVersion: '1.37.2'
  systemNodeVmSize: 'Standard_D4ds_v5'
  // Omit this block to skip creating a workload pool.
  // Removing it does not delete a pool that already exists.
  workloadPool: {
    nodeCount: 1
  }
}
