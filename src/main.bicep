param location string
import { ClusterConfigV1 } from './contracts/cluster-config.bicep'
param clusterConfig ClusterConfigV1

module locationModule './modules/location.bicep' = {
  name: 'resolve-location'
  params: {
    location: location
  }
}

module networking './modules/networking.bicep' = {
  name: 'deploy-lab-network'
  params: {
    location: location
    clusterIdentityPrincipalId: clusterIdentity.outputs.identityPrincipalId
  }
}

var clusterName = 'aks-bicep-lab'

module clusterIdentity './modules/cluster-identity.bicep' = {
  name: 'deploy-cluster-identity'
  params: {
    clusterName: clusterName
    location: location
  }
}

module aks './modules/aks.bicep' = {
  name: 'deploy-lab-aks'
  params: {
    clusterName: clusterName
    location: location
    kubernetesVersion: clusterConfig.kubernetesVersion
    nodeVmSize: clusterConfig.systemNodeVmSize
    nodeSubnetId: networking.outputs.nodeSubnetId
    clusterIdentityResourceId: clusterIdentity.outputs.identityResourceId
    systemNodeCount: clusterConfig.?systemNodeCount ?? 2
    workloadNodeCount: clusterConfig.?workloadPool.?nodeCount
  }
}

output selectedLocation string = locationModule.outputs.selectedLocation
output clusterIdentityResourceId string = clusterIdentity.outputs.identityResourceId
