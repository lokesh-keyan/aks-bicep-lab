param clusterName string
param location string
param kubernetesVersion string
param nodeVmSize string
param nodeSubnetId string
param clusterIdentityResourceId string
param systemNodeCount int
param workloadNodeCount int?

resource cluster 'Microsoft.ContainerService/managedClusters@2025-03-01' = {
  name: clusterName
  location: location
  sku: {
    name: 'Base'
    tier: 'Free'
  }
  identity: {
    type: 'UserAssigned'
    userAssignedIdentities: {
      '${clusterIdentityResourceId}': {}
    }
  }
  properties: {
    dnsPrefix: clusterName
    kubernetesVersion: kubernetesVersion
    disableLocalAccounts: true
    aadProfile: {
      managed: true
      enableAzureRBAC: true
    }
    agentPoolProfiles: [
      {
        name: 'system'
        mode: 'System'
        type: 'VirtualMachineScaleSets'
        osType: 'Linux'
        vmSize: nodeVmSize
        count: systemNodeCount
        availabilityZones: ['1']
        vnetSubnetID: nodeSubnetId
      }
    ]
    networkProfile: {
      networkPlugin: 'azure'
      networkPluginMode: 'Overlay'
      networkDataplane: 'cilium'
      outboundType: 'userAssignedNATGateway'
    }
  }
}

resource workloadPool 'Microsoft.ContainerService/managedClusters/agentPools@2025-03-01' = if (workloadNodeCount != null) {  parent: cluster
  name: 'workload'
  properties: {
    mode: 'User'
    type: 'VirtualMachineScaleSets'
    osType: 'Linux'
    vmSize: nodeVmSize
    count: workloadNodeCount ?? 1
    availabilityZones: ['1']
    vnetSubnetID: nodeSubnetId
  }
}
