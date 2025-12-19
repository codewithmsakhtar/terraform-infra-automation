locals {
  common_tags = {
    
    "managedby"= "terraform"
    "owner" = "prodopsteam"
    "environents"= "prod"
}
}
module "rg"{
source = "../../modules/azurerm_resource_group"
rg_name = "rg-prod-todoapp555"
location = "westus"
rg_tags = local.common_tags
}


module "stg"{
    depends_on = [ module.rg ]
source = "../../modules/azurerm_storage_account"
rg_name = "rg-prod-todoapp555"
location = "westus"
stg_name = "stgprodtodoapp"
tags = local.common_tags
}

module "key_vault"{
source = "../../modules/azurerm_key_vault"
rg_name = "rg-prod-todoapp555"
location = "westus"
kv_name = "kv-prod-todoapp555"
}

module "sql_db"{
    depends_on = [ module.rg,module.sql_server ]
source = "../../modules/azurerm_data_base"
server_id = module.sql_server.server_id
location = "westus"
tags = local.common_tags
sqldb_name = "sqldb-prod-todoapp"
}



module "acr"{
    depends_on = [ module.rg ]
source = "../../modules/azurerm_acr"
rg_name = "rg-prod-todoapp555"
location = "westus"
acr_name = "acrprodtodoapp"
tags = local.common_tags
}

module "sql_server"{
    depends_on = [ module.rg ]
source = "../../modules/azurerm_db_server"
rg_name = "rg-prod-todoapp555"
location = "westus"
server_name = "sqlserver-prod-todoapp"
tags = local.common_tags
admin_username ="prodopsadmin"
admin_password ="Password@123"
}

module "aks" {
    depends_on = [ module.rg ]

    source = "../../modules/azurerm_aks_cluster"
  location ="Japan East"
  aks_name ="aks-prod-todoapp"
  rg_name = "rg-prod-todoapp555"
  dns_prefix = "aks-prod-todoapp"
   tags = local.common_tags
}