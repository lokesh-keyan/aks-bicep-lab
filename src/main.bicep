param location string

module locationModule './modules/location.bicep' = {
  name: 'resolve-location'
  params: {
    location: location
  }
}

output selectedLocation string = locationModule.outputs.selectedLocation
