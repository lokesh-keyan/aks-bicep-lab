using '../../main.json'

param location = readEnvironmentVariable('LAB_DEPLOYMENT_LOCATION')
param clusterConfig = {
  schemaVersion: 1
  kubernetesVersion: '1.37.2'
  systemNodeVmSize: 'Standard_D4ds_v5'
  workloadPool: {
    nodeCount: 1
  }
}
