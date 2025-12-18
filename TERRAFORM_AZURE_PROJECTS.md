# Terraform + Azure Beginner Projects Guide

A curated collection of beginner-friendly projects to learn Infrastructure as Code (IaC) using Terraform and Microsoft Azure.

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Project 1: Static Website on Azure Storage](#project-1-static-website-on-azure-storage)
3. [Project 2: Azure Virtual Network Setup](#project-2-azure-virtual-network-setup)
4. [Project 3: Linux VM with Web Server](#project-3-linux-vm-with-web-server)
5. [Project 4: Azure App Service for Web Apps](#project-4-azure-app-service-for-web-apps)
6. [Learning Path](#learning-path)
7. [Best Practices](#best-practices)
8. [Additional Resources](#additional-resources)

---

## Prerequisites

Before starting these projects, ensure you have:

### Required Tools
- **Terraform** (v1.0+): [Download here](https://www.terraform.io/downloads)
- **Azure CLI**: [Installation guide](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
- **Azure Account**: [Free account](https://azure.microsoft.com/free/) ($200 credit for 30 days)
- **Code Editor**: VS Code with Terraform extension (recommended)

### Setup Steps
```bash
# Verify installations
terraform --version
az --version

# Login to Azure
az login

# Set your subscription (if you have multiple)
az account list --output table
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

### Basic Terraform Commands
```bash
terraform init      # Initialize working directory
terraform plan      # Preview changes
terraform apply     # Apply changes
terraform destroy   # Destroy infrastructure
terraform fmt       # Format code
terraform validate  # Validate configuration
```

---

## Project 1: Static Website on Azure Storage
**⭐ RECOMMENDED FOR ABSOLUTE BEGINNERS**

### Overview
Deploy a static website (HTML/CSS/JS) using Azure Storage Account with static website hosting enabled.

### What You'll Build
- Azure Resource Group
- Azure Storage Account
- Static Website configuration
- Sample HTML website

### Cost Estimate
- **~$0.01 - $0.50/month** (minimal storage and bandwidth)
- Covered by free tier in most cases

### Skills Learned
✅ Terraform provider configuration  
✅ Resource creation and dependencies  
✅ Variables and outputs  
✅ State file management  
✅ Azure authentication  

### Architecture
```
Azure Resource Group
└── Storage Account
    └── Static Website Container
        ├── index.html
        ├── error.html
        └── assets/
```

### Project Structure
```
project-1-static-website/
├── main.tf           # Main configuration
├── variables.tf      # Input variables
├── outputs.tf        # Output values
├── terraform.tfvars  # Variable values (gitignore this!)
├── website/
│   ├── index.html
│   ├── error.html
│   └── style.css
└── README.md
```

### Key Terraform Resources
- `azurerm_resource_group`
- `azurerm_storage_account`
- `azurerm_storage_blob`

### Learning Objectives
1. Understand Terraform workflow (init → plan → apply → destroy)
2. Work with Azure provider authentication
3. Use variables for reusable infrastructure
4. Access outputs to get website URL
5. Manage Terraform state

### Next Steps
- Add custom domain
- Configure Azure CDN for global distribution
- Enable HTTPS
- Implement CI/CD with GitHub Actions

---

## Project 2: Azure Virtual Network Setup
**🏗️ FOUNDATION PROJECT**

### Overview
Create a complete networking foundation that can be used for future Azure projects.

### What You'll Build
- Azure Resource Group
- Virtual Network (VNet)
- Multiple Subnets (web, app, database tiers)
- Network Security Groups (NSGs)
- Security rules (inbound/outbound)

### Cost Estimate
- **FREE** (VNets and NSGs have no direct cost)
- Only charged when resources use the network

### Skills Learned
✅ Azure networking fundamentals  
✅ Resource dependencies  
✅ Security best practices  
✅ Modular infrastructure design  
✅ Tags and organization  

### Architecture
```
Azure Resource Group
└── Virtual Network (10.0.0.0/16)
    ├── Web Subnet (10.0.1.0/24)
    │   └── NSG (Allow HTTP/HTTPS)
    ├── App Subnet (10.0.2.0/24)
    │   └── NSG (Allow App traffic)
    └── Database Subnet (10.0.3.0/24)
        └── NSG (Deny external access)
```

### Project Structure
```
project-2-vnet-setup/
├── main.tf
├── variables.tf
├── outputs.tf
├── network.tf        # VNet configuration
├── security.tf       # NSG rules
├── terraform.tfvars
└── README.md
```

### Key Terraform Resources
- `azurerm_resource_group`
- `azurerm_virtual_network`
- `azurerm_subnet`
- `azurerm_network_security_group`
- `azurerm_subnet_network_security_group_association`

### Learning Objectives
1. Design multi-tier network architecture
2. Configure security groups and rules
3. Use `depends_on` for resource dependencies
4. Organize code across multiple files
5. Implement tagging strategy

### Security Highlights
- **Principle of Least Privilege**: Only open necessary ports
- **Network Segmentation**: Separate tiers (web/app/db)
- **Default Deny**: Block all traffic except explicitly allowed

### Next Steps
- Add VPN Gateway for hybrid connectivity
- Configure Network Watcher
- Implement Azure Firewall
- Add route tables

---

## Project 3: Linux VM with Web Server
**💻 HANDS-ON COMPUTE PROJECT**

### Overview
Deploy a complete Linux virtual machine with automated web server installation accessible via public IP.

### What You'll Build
- Resource Group
- Virtual Network + Subnet
- Network Security Group
- Public IP Address
- Network Interface
- Linux Virtual Machine (Ubuntu)
- Apache/Nginx web server (via cloud-init)

### Cost Estimate
- **~$10-30/month** using B1s VM size
- **Tip**: Use B-series burstable VMs for learning
- **Important**: Remember to destroy when not in use!

### Skills Learned
✅ Complete infrastructure stack  
✅ VM configuration and sizing  
✅ SSH key management  
✅ Cloud-init automation  
✅ Public IP and DNS  
✅ Connecting to Azure VMs  

### Architecture
```
Azure Resource Group
├── Virtual Network
│   └── Subnet
├── Public IP
├── Network Security Group
│   ├── Allow SSH (22)
│   └── Allow HTTP (80)
├── Network Interface
└── Linux VM (Ubuntu)
    └── Apache Web Server (cloud-init)
```

### Project Structure
```
project-3-linux-vm/
├── main.tf
├── variables.tf
├── outputs.tf
├── network.tf
├── compute.tf
├── cloud-init.yaml   # Web server setup
├── terraform.tfvars
└── README.md
```

### Key Terraform Resources
- `azurerm_public_ip`
- `azurerm_network_interface`
- `azurerm_linux_virtual_machine`
- `azurerm_network_interface_security_group_association`

### Learning Objectives
1. Deploy and configure virtual machines
2. Manage SSH keys securely
3. Use cloud-init for automation
4. Configure public access and security
5. Connect and troubleshoot VMs

### Sample Cloud-Init Script
```yaml
#cloud-config
package_update: true
package_upgrade: true
packages:
  - apache2
runcmd:
  - echo "<h1>Hello from Terraform!</h1>" > /var/www/html/index.html
  - systemctl restart apache2
```

### Connecting to Your VM
```bash
# Get public IP from Terraform output
terraform output public_ip_address

# SSH into VM
ssh azureuser@<PUBLIC_IP> -i ~/.ssh/id_rsa
```

### Next Steps
- Add data disk for storage
- Implement auto-scaling with VM Scale Sets
- Configure load balancer
- Add monitoring with Azure Monitor

---

## Project 4: Azure App Service for Web Apps
**🚀 MODERN PAAS PROJECT**

### Overview
Deploy a Platform-as-a-Service (PaaS) web application without managing underlying infrastructure.

### What You'll Build
- Azure Resource Group
- App Service Plan
- Web App
- Optional: Deploy sample Node.js/Python app

### Cost Estimate
- **FREE tier available** (F1 plan)
- Basic tier: ~$13/month (B1)
- Great for learning without VM overhead

### Skills Learned
✅ PaaS vs IaaS concepts  
✅ App Service configuration  
✅ Application deployment  
✅ Environment variables  
✅ Scaling options  

### Architecture
```
Azure Resource Group
└── App Service Plan (Linux/Windows)
    └── Web App
        ├── Runtime (Node.js/Python/.NET)
        ├── App Settings
        └── Deployment Source
```

### Project Structure
```
project-4-app-service/
├── main.tf
├── variables.tf
├── outputs.tf
├── app-service.tf
├── terraform.tfvars
├── sample-app/
│   ├── index.js
│   └── package.json
└── README.md
```

### Key Terraform Resources
- `azurerm_service_plan`
- `azurerm_linux_web_app` or `azurerm_windows_web_app`
- `azurerm_app_service_source_control` (optional)

### Learning Objectives
1. Understand PaaS benefits and limitations
2. Configure app runtime and settings
3. Deploy applications to Azure
4. Use managed services effectively
5. Implement continuous deployment

### Runtime Options
- **.NET** (C#, F#)
- **Node.js**
- **Python**
- **Java**
- **PHP**
- **Ruby**
- **Container** (Docker)

### Sample App Settings
```hcl
app_settings = {
  "NODE_ENV"              = "production"
  "WEBSITE_NODE_DEFAULT_VERSION" = "~18"
  "CUSTOM_VAR"            = "my-value"
}
```

### Next Steps
- Connect to Azure SQL Database
- Add Application Insights monitoring
- Configure custom domains and SSL
- Implement deployment slots (staging/production)

---

## Learning Path

### Recommended Order

#### Week 1: Foundations
**Project 1** - Static Website
- Get comfortable with Terraform basics
- Understand Azure authentication
- Learn state management

#### Week 2: Networking
**Project 2** - Virtual Network Setup
- Master Azure networking
- Understand security groups
- Build reusable modules

#### Week 3: Compute
**Project 3** - Linux VM
- Work with virtual machines
- Practice SSH and cloud-init
- End-to-end infrastructure

#### Week 4: Modern Apps
**Project 4** - App Service
- Explore PaaS offerings
- Deploy real applications
- Compare with VM approach

### Progression Tips
1. **Complete projects sequentially** - Each builds on previous knowledge
2. **Destroy after learning** - Practice `terraform destroy` to manage costs
3. **Version control** - Initialize Git repo for each project
4. **Document learnings** - Keep notes on challenges and solutions
5. **Experiment** - Modify variables, try different regions

---

## Best Practices

### Terraform
- ✅ Use `.gitignore` for sensitive files (`*.tfstate`, `*.tfvars`)
- ✅ Always run `terraform fmt` before committing
- ✅ Use meaningful resource names
- ✅ Add comments for complex configurations
- ✅ Implement remote state for team projects

### Azure
- ✅ Use consistent naming conventions
- ✅ Apply tags for organization (`Environment`, `Project`, `Owner`)
- ✅ Choose appropriate regions (use closest for learning)
- ✅ Enable cost alerts
- ✅ Use free tiers when available

### Security
- ✅ Never commit credentials to Git
- ✅ Use Azure Key Vault for secrets
- ✅ Follow principle of least privilege
- ✅ Regularly review NSG rules
- ✅ Enable Azure Security Center recommendations

### Cost Management
- ✅ Set up budget alerts in Azure Portal
- ✅ Use Azure Cost Calculator before deploying
- ✅ Destroy resources when not needed
- ✅ Use B-series VMs for development
- ✅ Monitor billing regularly

---

## Additional Resources

### Official Documentation
- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Documentation](https://docs.microsoft.com/azure)
- [Terraform Learn](https://learn.hashicorp.com/terraform)

### Terraform Naming Conventions
```
# Resource naming example
azurerm_resource_group.rg_main
azurerm_storage_account.st_website
azurerm_virtual_network.vnet_main
azurerm_linux_virtual_machine.vm_web01
```

### Useful Azure CLI Commands
```bash
# List all resources in a group
az resource list --resource-group <RG_NAME> --output table

# Check current subscription
az account show --output table

# List available VM sizes
az vm list-sizes --location eastus --output table

# Get public IP of a VM
az vm show -d -g <RG_NAME> -n <VM_NAME> --query publicIps -o tsv
```

### Sample .gitignore for Terraform
```
# Terraform
*.tfstate
*.tfstate.*
.terraform/
*.tfvars
override.tf
override.tf.json

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp
```

### Community Resources
- [Terraform Registry](https://registry.terraform.io/) - Modules and providers
- [Azure Samples](https://github.com/Azure-Samples) - Example projects
- [r/Terraform](https://reddit.com/r/Terraform) - Community discussions
- [HashiCorp Learn](https://learn.hashicorp.com/) - Interactive tutorials

---

## Quick Reference Card

### Essential Terraform Commands
| Command | Purpose |
|---------|---------|
| `terraform init` | Initialize working directory |
| `terraform plan` | Preview changes |
| `terraform apply` | Create/update infrastructure |
| `terraform destroy` | Delete all resources |
| `terraform fmt` | Format code |
| `terraform validate` | Check syntax |
| `terraform output` | Show output values |
| `terraform state list` | List resources in state |

### Common Azure Resource Abbreviations
| Resource | Abbreviation | Example |
|----------|--------------|---------|
| Resource Group | rg | rg-project-dev |
| Storage Account | st | stwebsiteprod |
| Virtual Network | vnet | vnet-main-eastus |
| Subnet | snet | snet-web |
| Network Security Group | nsg | nsg-web-tier |
| Virtual Machine | vm | vm-web01 |
| Public IP | pip | pip-vm-web01 |
| App Service Plan | asp | asp-webapp-prod |

---

## Next Steps After Completing These Projects

### Intermediate Projects
1. **Multi-tier Application** - Web server + Database + Load balancer
2. **Kubernetes Cluster** - Azure Kubernetes Service (AKS)
3. **Serverless Architecture** - Azure Functions + Cosmos DB
4. **Hub-Spoke Network** - Advanced networking topology

### Advanced Topics
- Terraform modules and module registry
- Remote state with Azure Storage
- Workspaces for multiple environments
- CI/CD with Azure DevOps or GitHub Actions
- Terraform Cloud for team collaboration
- Azure Landing Zones

### Certifications to Consider
- **HashiCorp Certified: Terraform Associate**
- **Microsoft Certified: Azure Fundamentals (AZ-900)**
- **Microsoft Certified: Azure Administrator (AZ-104)**

---

## Troubleshooting Common Issues

### Issue: "Provider authentication failed"
```bash
# Solution: Ensure you're logged in
az login
az account show
```

### Issue: "Resource name already exists"
```bash
# Solution: Use unique names or check existing resources
az resource list --output table
```

### Issue: "Subscription not found"
```bash
# Solution: Set correct subscription
az account list --output table
az account set --subscription "SUBSCRIPTION_ID"
```

### Issue: "Insufficient quota"
```bash
# Solution: Check quotas or request increase
az vm list-usage --location eastus --output table
```

---

## Contributing and Feedback

Feel free to extend these projects with:
- Additional security configurations
- Monitoring and logging
- Backup and disaster recovery
- High availability setups

**Happy Learning! 🚀**

*Last Updated: December 2025*
