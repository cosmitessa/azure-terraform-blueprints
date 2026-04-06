# Azure Terraform Blueprints

A collection of modular Terraform blueprints for deploying infrastructure. This is for reusability.

I used `terraform-docs` to ensure the infrastructure is self-documenting. Every variable has a clear description and type, making it easy for other engineers to consume these modules as a library.

---

## 📂 Modules

Every module in this library is designed to be self-contained, meaning it includes its own Identity (RBAC) and Diagnostic Settings to ensure day-one observability.

* compute - App Service Plan, App Service, Linux Web App and Application Insights
* container - Container App Environment, Container App, Monitoring
* monitoring - Log Analytics Workspace, Log Analytics Solution
* network - Virtual Network, Subnet, Network Security Group, Public IP, Route Table, NAT Gateway, Monitoring
* security - Key Vault, Monitoring
* storage - Storage Account, Storage Container, Monitor


---

# Terraform Docs

These are blueprints so not a lot of information is documented within these.


```bash

terraform-docs markdown table --output-file README.md --output-mode inject .

```


<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >=1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.9.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.9.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azurerm_client_config.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/client_config) | data source |
| [azurerm_resource_group.rg](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) | data source |

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->