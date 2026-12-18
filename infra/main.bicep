@minLength(3) 
@maxLength(6) 
param prefixe string 

  
@allowed(['dev', 'test', 'prod']) 
param environnement string   
param location string = resourceGroup().location 
param tags object
@allowed(['Standard_LRS', 'Standard_GRS'])
param sku_name string

var nomCompte = take(toLower('st${prefixe}${environnement}${uniqueString(resourceGroup().id)}'), 24) 
 
resource compte 'Microsoft.Storage/storageAccounts@2026-09-01' = { 
  name: nomCompte 
  location: location 
  tags: tags 
  kind: 'StorageV2' 
  sku: { 
    name: sku_name
  } 
  properties: { 
    minimumTlsVersion: 'TLS1_2' 
    allowBlobPublicAccess: false 
  } 
} 


output idCompte string = compte.id
output urlBlob string = compte.properties.primaryEndpoints.blob
