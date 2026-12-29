targetScope = 'subscription'

param acrName string

resource sharedGroup 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-aks-bicep-lab-shared'
  location: 'westus2'
}

module registry './acr.bicep' = {
  name: 'deploy-lab-acr'
  scope: sharedGroup
  params: {
    acrName: acrName
  }
}
