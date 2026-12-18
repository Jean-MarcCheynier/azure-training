using '../main.bicep'

param prefixe = '498930'          // votre numéro de poste, 3 à 6 caractères minuscules 
param environnement = 'dev' 
param tags = { 
  environnement: 'dev' 
  cout: 'formation' 
} 
param sku_name = 'Standard_LRS'
