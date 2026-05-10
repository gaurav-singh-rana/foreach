variable "rg_names" {}
resource "azurerm_resource_group" "rgs" {



  # for_each = toset(["rg1", "rg2", "rg3", "rg4"]) 
  for_each = var.rg_names

  name     = each.key
  location = each.value

}