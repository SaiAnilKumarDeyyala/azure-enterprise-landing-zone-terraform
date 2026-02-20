data "azurerm_subscription" "current" {
}

resource "azurerm_management_group" "tenant_root" {
  display_name = "Tenant Root Group"

  subscription_ids = [
    data.azurerm_subscription.current.subscription_id,
  ]
}

resource "azurerm_management_group" "platform" {
  display_name               = "ChildGroup"
  parent_management_group_id = azurerm_management_group.tenant_root.id
}