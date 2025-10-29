provider "azurerm" {
  features {}
}

# Define the management groups
resource "azurerm_management_group" "example" {
  name     = "example-management-group"
  display_name = "Example Management Group"
}

# Associate a subscription with the management group
resource "azurerm_management_group_subscription_association" "example" {
  management_group_id = azurerm_management_group.example.id
  subscription_id     = "00000000-0000-0000-0000-000000000000" # Replace with your subscription ID
}