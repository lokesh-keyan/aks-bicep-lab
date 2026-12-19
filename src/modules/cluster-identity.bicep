param clusterName string
param location string

resource clusterIdentity 'Microsoft.ManagedIdentity/userAssignedIdentities@2024-11-30' = {
  name: '${clusterName}-control-plane'
  location: location
}

output identityResourceId string = clusterIdentity.id
output identityPrincipalId string = clusterIdentity.properties.principalId
