# Project 1: Static Website on Azure Storage

Deploy a beautiful static website using Azure Storage Account and Terraform Infrastructure as Code.

## 🎯 Project Overview

This beginner-friendly project demonstrates how to:
- Use Terraform to provision Azure infrastructure
- Configure Azure Storage for static website hosting
- Deploy a modern, responsive website
- Manage infrastructure as code

## 📋 Prerequisites

Before starting, ensure you have:

✅ **Terraform** (v1.0+) installed  
✅ **Azure CLI** installed  
✅ **Azure Account** (Free tier works!)  
✅ **Code Editor** (VS Code recommended)

### Verify Your Setup

```bash
# Check Terraform version
terraform --version

# Check Azure CLI version
az --version

# Login to Azure
az login

# Verify your subscription
az account show
```

## 🏗️ Architecture

```
Azure Resource Group
└── Storage Account (StorageV2)
    └── Static Website Container ($web)
        ├── index.html
        ├── error.html
        └── style.css
```

## 📁 Project Structure

```
project-1-static-website/
├── main.tf              # Main Terraform configuration
├── variables.tf         # Input variables
├── outputs.tf          # Output values
├── terraform.tfvars    # Your variable values
├── .gitignore          # Git ignore patterns
├── README.md           # This file
└── website/
    ├── index.html      # Homepage
    ├── error.html      # 404 page
    └── style.css       # Styling
```

## 🚀 Deployment Steps

### Step 1: Customize Configuration

Edit `terraform.tfvars` to customize your deployment:

```hcl
# Change storage account name to something unique
storage_account_name = "tflearnwebYOURNAME123"

# Optional: Change region
location = "eastus"  # or "centralindia", "westeurope", etc.
```

> **Important**: Storage account names must be globally unique across all of Azure!

### Step 2: Initialize Terraform

```bash
# Navigate to project directory
cd c:\Users\hp\Desktop\Switch\AzureTerra\project-1-static-website

# Initialize Terraform (downloads Azure provider)
terraform init
```

**Expected Output**:
```
Initializing the backend...
Initializing provider plugins...
- Finding hashicorp/azurerm versions matching "~> 3.0"...
- Installing hashicorp/azurerm v3.x.x...
Terraform has been successfully initialized!
```

### Step 3: Validate Configuration

```bash
# Format code (optional but recommended)
terraform fmt

# Validate configuration
terraform validate
```

**Expected Output**: `Success! The configuration is valid.`

### Step 4: Preview Changes

```bash
# See what Terraform will create
terraform plan
```

**What to Look For**:
- ✅ `Plan: 6 to add, 0 to change, 0 to destroy`
- ✅ Resource group, storage account, and 3 blobs will be created

### Step 5: Deploy Infrastructure

```bash
# Apply changes
terraform apply
```

**Process**:
1. Terraform will show the plan again
2. Type `yes` to confirm
3. Wait for deployment (~1-2 minutes)

**Expected Output**:
```
Apply complete! Resources: 6 added, 0 changed, 0 destroyed.

Outputs:

location = "eastus"
primary_web_host = "tflearnwebsite123.z13.web.core.windows.net"
resource_group_name = "tflearn-rg"
storage_account_name = "tflearnwebsite123"
website_url = "https://tflearnwebsite123.z13.web.core.windows.net/"
```

### Step 6: Access Your Website

```bash
# Get website URL
terraform output website_url
```

Copy the URL and open it in your browser! 🎉

## 🔍 Verification

### Check Website

1. **Homepage**: Navigate to the URL from `terraform output website_url`
   - Should display a modern, gradient-styled page
   - Check for smooth animations

2. **Error Page**: Add `/nonexistent` to the URL
   - Should show custom 404 page
   - Should have "Back to Home" button

### Verify in Azure Portal

1. Login to [portal.azure.com](https://portal.azure.com)
2. Navigate to Resource Groups → `tflearn-rg`
3. Click on Storage Account → `tflearnwebsite123`
4. Go to **Static website** (under Data management)
5. Verify primary endpoint matches Terraform output

### Check Uploaded Files

In Azure Portal:
1. Storage Account → Containers
2. Click `$web` container
3. Verify three files are present:
   - `index.html`
   - `error.html`
   - `style.css`

## 📊 Terraform Commands Reference

```bash
# View all outputs
terraform output

# View specific output
terraform output website_url

# List resources in state
terraform state list

# Show detailed resource info
terraform show

# Refresh outputs
terraform refresh
```

## 🧹 Cleanup

**Always destroy resources after learning to avoid charges!**

```bash
# Destroy all resources
terraform destroy
```

**Process**:
1. Terraform shows what will be destroyed
2. Type `yes` to confirm
3. Wait for deletion (~1 minute)

**Expected Output**:
```
Destroy complete! Resources: 6 destroyed.
```

## 💰 Cost Information

- **Monthly Cost**: ~$0.01 - $0.50
- **Storage**: First 5GB free
- **Bandwidth**: First 5GB outbound free
- **Covered by**: Azure free tier in most cases

**Best Practice**: Run `terraform destroy` when not using!

## 🎓 What You Learned

✅ Terraform workflow (init → plan → apply → destroy)  
✅ Azure provider configuration  
✅ Resource dependencies  
✅ Variable usage and customization  
✅ Output values  
✅ State file management  
✅ Azure Storage static website hosting

## 🔧 Troubleshooting

### Storage Name Already Exists

**Error**: `storage account name is already taken`

**Solution**: Change `storage_account_name` in `terraform.tfvars` to something unique:
```hcl
storage_account_name = "tflearnYOURNAME123"
```

### Authentication Failed

**Error**: `Error validating provider credentials`

**Solution**:
```bash
az login
az account show
```

### Website Not Accessible

**Issue**: URL returns 404 or "This site can't be reached"

**Solutions**:
1. Wait 1-2 minutes for DNS propagation
2. Verify URL from `terraform output website_url`
3. Check if files were uploaded (Azure Portal → $web container)

### Terraform Init Fails

**Error**: Network or download issues

**Solution**:
```bash
# Clear Terraform cache
rm -rf .terraform
rm .terraform.lock.hcl

# Re-initialize
terraform init
```

## 🚀 Next Steps

Enhance your project with:

### 1. Add More Pages
Create `about.html`, `contact.html` in `/website` folder and add them to `main.tf`:

```hcl
resource "azurerm_storage_blob" "about" {
  name                   = "about.html"
  storage_account_name   = azurerm_storage_account.website.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"
  source                 = "${path.module}/website/about.html"
}
```

### 2. Add Images
- Create `website/images/` folder
- Add images
- Upload via Terraform blob resources

### 3. Custom Domain
- Purchase domain
- Configure DNS CNAME record
- Add custom domain in Azure Portal

### 4. Azure CDN
- Add CDN profile and endpoint in Terraform
- Enable global content delivery
- Improve performance

### 5. CI/CD Pipeline
- Create GitHub repository
- Add GitHub Actions workflow
- Automate deployment on push

## 📚 Additional Resources

- [Terraform Azure Provider Docs](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Storage Static Websites](https://learn.microsoft.com/azure/storage/blobs/storage-blob-static-website)
- [Terraform Learn](https://learn.hashicorp.com/terraform)

## 🎉 Congratulations!

You've successfully deployed infrastructure using Terraform and Azure! This is your first step into Infrastructure as Code.

**Ready for more?** Check out Project 2: Azure Virtual Network Setup!

---

**Project**: Terraform + Azure Beginner Guide - Project 1  
**Last Updated**: December 2024  
**Maintained With**: ❤️ and ☕
