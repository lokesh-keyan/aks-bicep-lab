param location string
param clusterIdentityPrincipalId string

resource vnet 'Microsoft.Network/virtualNetworks@2024-10-01' = {
  name: 'vnet-aks-bicep-lab'
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: ['10.20.0.0/16']
    }
  }
}

resource nodeNsg 'Microsoft.Network/networkSecurityGroups@2024-10-01' = {
  name: 'nsg-aks-bicep-lab-nodes'
  location: location
}

resource natPublicIp 'Microsoft.Network/publicIPAddresses@2024-10-01' = {
  name: 'pip-aks-bicep-lab-nat'
  location: location
  zones: ['1']
  sku: {
    name: 'Standard'
  }
  properties: {
    publicIPAllocationMethod: 'Static'
  }
}

resource natGateway 'Microsoft.Network/natGateways@2024-10-01' = {
  name: 'nat-aks-bicep-lab'
  location: location
  zones: ['1']
  sku: {
    name: 'Standard'
  }
  properties: {
    publicIpAddresses: [
      {
        id: natPublicIp.id
      }
    ]
  }
}

resource nodeSubnet 'Microsoft.Network/virtualNetworks/subnets@2024-10-01' = {
  parent: vnet
  name: 'snet-aks-nodes'
  properties: {
    addressPrefix: '10.20.1.0/24'
    networkSecurityGroup: {
      id: nodeNsg.id
    }
    natGateway: {
      id: natGateway.id
    }
    defaultOutboundAccess: false
  }
}

var networkContributorRoleId = subscriptionResourceId(
  'Microsoft.Authorization/roleDefinitions',
  '4d97b98b-1d4f-4787-a291-c67834d212e7'
)

resource subnetAccess 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(nodeSubnet.id, clusterIdentityPrincipalId, networkContributorRoleId)
  scope: nodeSubnet
  properties: {
    roleDefinitionId: networkContributorRoleId
    principalId: clusterIdentityPrincipalId
    principalType: 'ServicePrincipal'
  }
}

output nodeSubnetId string = nodeSubnet.id
