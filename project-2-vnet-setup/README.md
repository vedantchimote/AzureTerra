# Project 2: Azure Virtual Network Setup

Deploy a complete multi-tier network infrastructure using Terraform with three-tier architecture (Web, App, Database).

## 🎯 Project Overview

This project demonstrates:
- Multi-tier network architecture
- Network segmentation for security
- Network Security Groups (NSGs) with layered security
- Subnet design and CIDR planning
- Infrastructure as Code for networking

## 📋 Prerequisites

✅ **Terraform** (v1.0+) installed  
✅ **Azure CLI** installed and authenticated  
✅ **Azure Account** with active subscription  
✅ **Git** (optional, for version control)

## 🏗️ Network Architecture

```
Azure Resource Group: tflearn-vnet-rg
│
└── Virtual Network: tflearn-vnet (10.0.0.0/16)
    │
    ├── Web Subnet (10.0.1.0/24)
    │   └── NSG: web-tier-nsg
    │       ├── ✅ Allow HTTP (80) from Internet
    │       ├── ✅ Allow HTTPS (443) from Internet
    │       └── ✅ Allow SSH (22) from Internet
    │
    ├── App Subnet (10.0.2.0/24)
    │   └── NSG: app-tier-nsg
    │       ├── ✅ Allow port 8080 from Web Tier
    │       ├── ✅ Allow SSH from Web Tier
    │       └── ❌ Deny direct Internet access
    │
    └── Database Subnet (10.0.3.0/24)
        └── NSG: db-tier-nsg
            ├── ✅ Allow MySQL (3306) from App Tier  
            ├── ✅ Allow PostgreSQL (5432) from App Tier
            ├── ✅ Allow SSH from App Tier
            └── ❌ Deny all other traffic
```

## 📁 Project Structure

```
project-2-vnet-setup/
├── main.tf              # Provider & resource group
├── variables.tf         # Input variables
├── outputs.tf          # Output values
├── network.tf          # VNet & subnets
├── security.tf         # NSGs & rules
├── terraform.tfvars    # Variable values
├── .gitignore          # Git ignore
└── README.md           # This file
```

## 🔒 Security Architecture

### Defense in Depth

1. **Network Segmentation**
   - Separate subnets for each tier
   - Isolated failure domains
   - Controlled traffic flow

2. **Least Privilege**
   - Only necessary ports open
   - Source IP restrictions
   - No unnecessary access

3. **Layered Security**
   - NSGs at subnet level
   - Rules prioritized correctly
   - Default deny policy

### Traffic Flow Rules

| Source | → | Destination | Port | Status |
|--------|---|-------------|------|--------|
| Internet | → | Web Tier | 80, 443, 22 | ✅ Allowed |
| Web Tier | → | App Tier | 8080, 22 | ✅ Allowed |
| App Tier | → | DB Tier | 3306, 5432, 22 | ✅ Allowed |
| Internet | → | App Tier | Any | ❌ Denied |
| Internet | → | DB Tier | Any | ❌ Denied |
| Web Tier | → | DB Tier | Any | ❌ Denied |

## 🚀 Deployment Steps

### Step 1: Customize Configuration

Edit `terraform.tfvars` if needed:

```hcl
location            = "eastus"
resource_group_name = "tflearn-vnet-rg"
vnet_name          = "tflearn-vnet"

# Modify CIDR blocks if needed
vnet_address_space = ["10.0.0.0/16"]
web_subnet_prefix  = "10.0.1.0/24"
app_subnet_prefix  = "10.0.2.0/24"
db_subnet_prefix   = "10.0.3.0/24"
```

### Step 2: Initialize Terraform

```bash
cd c:\Users\hp\Desktop\Switch\AzureTerra\project-2-vnet-setup

# Initialize
terraform init
```

### Step 3: Validate & Format

```bash
# Format code
terraform fmt

# Validate configuration
terraform validate
```

### Step 4: Preview Changes

```bash
terraform plan
```

**Expected Resources**:
- 1 Resource Group
- 1 Virtual Network
- 3 Subnets
- 3 Network Security Groups
- 13 Security Rules
- 3 NSG-Subnet Associations

**Total: 21 resources**

### Step 5: Deploy Infrastructure

```bash
terraform apply

# Type 'yes' when prompted
```

**Deployment time**: ~2-3 minutes

### Step 6: View Outputs

```bash
terraform output
```

## 🔍 Verification

### Using Azure CLI

```bash
# List VNet
az network vnet list \
  -g tflearn-vnet-rg \
  --output table

# List Subnets
az network vnet subnet list \
  -g tflearn-vnet-rg \
  --vnet-name tflearn-vnet \
  --output table

# List NSGs
az network nsg list \
  -g tflearn-vnet-rg \
  --output table

# View Web Tier NSG Rules
az network nsg rule list \
  -g tflearn-vnet-rg \
  --nsg-name web-tier-nsg \
  --output table
```

### Using Azure Portal

1. Login to [portal.azure.com](https://portal.azure.com)
2. Navigate to **Resource Groups** → `tflearn-vnet-rg`
3. Click on **tflearn-vnet**
4. Verify:
   - Address space: 10.0.0.0/16
   - 3 subnets created
   - Each subnet has NSG attached

5. Click on each **NSG** to review security rules

## 💰 Cost Information

**This project is FREE!**

- ✅ Virtual Networks: **No charge**
- ✅ Subnets: **No charge**
- ✅ Network Security Groups: **No charge**
- ✅ Security Rules: **No charge**

**Note**: You only pay when resources (VMs, databases, etc.) use the network.

## 🎓 What You'll Learn

✅ **Azure Networking Fundamentals**
- VNet design and CIDR planning
- Subnet segmentation strategies
- Address space allocation

✅ **Network Security**
- NSG configuration and management
- Security rule priorities
- Defense-in-depth strategy
- Traffic flow control

✅ **Terraform Skills**
- Resource dependencies (`depends_on`)
- Multi-file organization
- Resource associations
- Complex configurations

✅ **Best Practices**
- Network tier separation
- Least privilege access
- Proper tagging
- Infrastructure modularity

## 🔧 Troubleshooting

### Issue: CIDR Block Overlap

**Error**: `address space overlaps with existing subnet`

**Solution**: Ensure subnet CIDRs are within VNet range and don't overlap:
```hcl
vnet_address_space = ["10.0.0.0/16"]    # Main VNet
web_subnet_prefix  = "10.0.1.0/24"      # 10.0.1.0 - 10.0.1.255
app_subnet_prefix  = "10.0.2.0/24"      # 10.0.2.0 - 10.0.2.255  
db_subnet_prefix   = "10.0.3.0/24"      # 10.0.3.0 - 10.0.3.255
```

### Issue: NSG Not Applied

**Problem**: NSG rules not working

**Solution**: Verify NSG is associated with subnet:
```bash
az network vnet subnet show \
  -g tflearn-vnet-rg \
  --vnet-name tflearn-vnet \
  -n web-subnet \
  --query networkSecurityGroup
```

### Issue: Too Many Default Rules

**Observation**: More rules than created

**Explanation**: Azure adds default rules automatically:
- AllowVnetInBound (Priority 65000)
- AllowAzureLoadBalancerInBound (Priority 65001)
- DenyAllInBound (Priority 65500)

Your custom rules (priority 100-4000) take precedence.

## 🧹 Cleanup

**Destroy all resources** when done:

```bash
terraform destroy

# Type 'yes' to confirm
```

**Note**: Since these resources are free, you can keep them if planning Project 3!

## 🚀 Next Steps

### Use This Network for Future Projects

This VNet can be used as the foundation for:
- **Project 3**: Linux VM with Web Server
- Deploy VMs into these subnets
- Test security rules
- Build multi-tier applications

### Enhance This Network

1. **Add More Subnets**
   - Management subnet
   - DMZ subnet
   - Bastion subnet

2. **Advanced Security**
   - Azure Firewall
   - Application Security Groups
   - DDoS Protection

3. **Connectivity**
   - VNet Peering
   - VPN Gateway
   - ExpressRoute

4. **Monitoring**
   - Network Watcher
   - Flow logs
   - Traffic Analytics

## 📊 Network Planning Reference

### Subnet Sizing

| Subnet | CIDR | Usable IPs | Purpose |
|--------|------|------------|---------|
| Web | /24 | 251 | Web servers, load balancers |
| App | /24 | 251 | Application servers |
| Database | /24 | 251 | Database servers |

**Note**: Azure reserves 5 IPs per subnet (.0, .1, .2, .3, .255)

### Common CIDR Blocks

| CIDR | Hosts | Use Case |
|------|-------|----------|
| /16 | 65,536 | Large enterprise VNet |
| /20 | 4,096 | Medium VNet |
| /24 | 256 | Standard subnet |
| /26 | 64 | Small subnet |
| /28 | 16 | Micro subnet |

## 🎯 Success Criteria

| Check | Status |
|-------|--------|
| VNet created with 10.0.0.0/16 | ✅ |
| 3 subnets created | ✅ |
| 3 NSGs created | ✅ |
| NSGs associated with subnets | ✅ |
| Security rules configured | ✅ |
| No cost incurred | ✅ |

## 📚 Additional Resources

- [Azure Virtual Network Documentation](https://learn.microsoft.com/azure/virtual-network/)
- [Network Security Groups](https://learn.microsoft.com/azure/virtual-network/network-security-groups-overview)
- [Terraform azurerm_virtual_network](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network)
- [Azure Network Security Best Practices](https://learn.microsoft.com/azure/security/fundamentals/network-best-practices)

---

**Project**: Terraform + Azure Beginner Guide - Project 2  
**Difficulty**: ⭐⭐ Intermediate  
**Cost**: 💰 FREE  
**Time to Complete**: ~20 minutes  

**Ready for Project 3?** Deploy a Linux VM into this network! 🚀
