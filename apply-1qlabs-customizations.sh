#!/bin/bash

# 1QLabs Customizations for Cloud Foundation Fabric
# This script applies all 1QLabs-specific defaults to the modules

echo "🇦🇺 Applying 1QLabs customizations to Cloud Foundation Fabric modules..."

# Organization defaults
ORG_ID="897594266095"
BILLING_ACCOUNT="017E3D-AB09E2-10DFE6"
PREFIX="test1q"
PRIMARY_REGION="australia-southeast1"
SECONDARY_REGION="australia-southeast2"

# 1. Project module customizations
echo "Customizing project module..."
if [ -f "modules/project/variables.tf" ]; then
  # Add billing account default
  sed -i '/variable "billing_account" {/,/^}/s/default\s*=.*/default = "017E3D-AB09E2-10DFE6"/' modules/project/variables.tf 2>/dev/null || \
  sed -i '/variable "billing_account" {/a\  default = "017E3D-AB09E2-10DFE6"' modules/project/variables.tf

  # Add prefix default
  sed -i '/variable "prefix" {/,/^}/s/default\s*=.*/default = "test1q"/' modules/project/variables.tf 2>/dev/null || \
  sed -i '/variable "prefix" {/a\  default = "test1q"' modules/project/variables.tf

  # Add default labels
  cat >> modules/project/variables.tf << 'EOF'

# 1QLabs default labels
variable "default_1qlabs_labels" {
  description = "Default labels for 1QLabs resources"
  type        = map(string)
  default = {
    environment = "dev"
    managed_by  = "terraform"
    domain      = "test-1qlabs-ai"
  }
}
EOF
fi

# 2. Project Factory module customizations
echo "Customizing project-factory module..."
if [ -f "modules/project-factory/variables.tf" ]; then
  sed -i '/variable "billing_account" {/,/^}/s/default\s*=.*/default = "017E3D-AB09E2-10DFE6"/' modules/project-factory/variables.tf 2>/dev/null || \
  sed -i '/variable "billing_account" {/a\  default = "017E3D-AB09E2-10DFE6"' modules/project-factory/variables.tf

  sed -i '/variable "prefix" {/,/^}/s/default\s*=.*/default = "test1q"/' modules/project-factory/variables.tf 2>/dev/null || \
  sed -i '/variable "prefix" {/a\  default = "test1q"' modules/project-factory/variables.tf
fi

# 3. GCS module - Set default location to Australia
echo "Customizing gcs module..."
if [ -f "modules/gcs/variables.tf" ]; then
  sed -i '/variable "location" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/gcs/variables.tf 2>/dev/null || \
  sed -i '/variable "location" {/a\  default = "australia-southeast1"' modules/gcs/variables.tf

  sed -i '/variable "prefix" {/,/^}/s/default\s*=.*/default = "test1q"/' modules/gcs/variables.tf 2>/dev/null || \
  sed -i '/variable "prefix" {/a\  default = "test1q"' modules/gcs/variables.tf
fi

# 4. BigQuery Dataset module - Set default location to Australia
echo "Customizing bigquery-dataset module..."
if [ -f "modules/bigquery-dataset/variables.tf" ]; then
  sed -i '/variable "location" {/,/^}/s/default\s*=\s*"[^"]*"/default = "australia-southeast1"/' modules/bigquery-dataset/variables.tf
fi

# 5. KMS module - Set default location to Australia
echo "Customizing kms module..."
if [ -f "modules/kms/variables.tf" ]; then
  sed -i '/variable "location" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/kms/variables.tf 2>/dev/null || \
  sed -i '/variable "location" {/a\  default = "australia-southeast1"' modules/kms/variables.tf
fi

# 6. Secret Manager module - Set default locations to Australia
echo "Customizing secret-manager module..."
if [ -f "modules/secret-manager/variables.tf" ]; then
  sed -i '/variable "locations" {/,/^}/s/default\s*=.*/default = ["australia-southeast1", "australia-southeast2"]/' modules/secret-manager/variables.tf 2>/dev/null || \
  sed -i '/variable "locations" {/a\  default = ["australia-southeast1", "australia-southeast2"]' modules/secret-manager/variables.tf
fi

# 7. GKE Cluster module - Set default location to Australia
echo "Customizing gke-cluster-standard module..."
if [ -f "modules/gke-cluster-standard/variables.tf" ]; then
  sed -i '/variable "location" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/gke-cluster-standard/variables.tf 2>/dev/null || \
  sed -i '/variable "location" {/a\  default = "australia-southeast1"' modules/gke-cluster-standard/variables.tf
fi

# 8. Organization module - Set org ID default
echo "Customizing organization module..."
if [ -f "modules/organization/variables.tf" ]; then
  sed -i '/variable "organization_id" {/,/^}/s/default\s*=.*/default = "organizations\/897594266095"/' modules/organization/variables.tf 2>/dev/null || \
  sed -i '/variable "organization_id" {/a\  default = "organizations/897594266095"' modules/organization/variables.tf
fi

# 9. Folder module - Set org ID default
echo "Customizing folder module..."
if [ -f "modules/folder/variables.tf" ]; then
  cat >> modules/folder/variables.tf << 'EOF'

# 1QLabs default organization
variable "default_org_id" {
  description = "Default organization ID for 1QLabs"
  type        = string
  default     = "organizations/897594266095"
}
EOF
fi

# 10. Net-VPC module - Set default regions
echo "Customizing net-vpc module..."
if [ -f "modules/net-vpc/variables.tf" ]; then
  cat >> modules/net-vpc/variables.tf << 'EOF'

# 1QLabs default regions
variable "default_regions" {
  description = "Default regions for 1QLabs infrastructure"
  type        = map(string)
  default = {
    primary   = "australia-southeast1"
    secondary = "australia-southeast2"
  }
}
EOF
fi

# 11. Data Catalog Policy Tag - Set default location
echo "Customizing data-catalog-policy-tag module..."
if [ -f "modules/data-catalog-policy-tag/variables.tf" ]; then
  sed -i '/variable "location" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/data-catalog-policy-tag/variables.tf 2>/dev/null || \
  sed -i '/variable "location" {/a\  default = "australia-southeast1"' modules/data-catalog-policy-tag/variables.tf
fi

# 12. Certificate Authority Service - Set default location
echo "Customizing certificate-authority-service module..."
if [ -f "modules/certificate-authority-service/variables.tf" ]; then
  sed -i '/variable "location" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/certificate-authority-service/variables.tf 2>/dev/null || \
  sed -i '/variable "location" {/a\  default = "australia-southeast1"' modules/certificate-authority-service/variables.tf
fi

# 13. GCVE Private Cloud - Set default region
echo "Customizing gcve-private-cloud module..."
if [ -f "modules/gcve-private-cloud/variables.tf" ]; then
  sed -i '/variable "region" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/gcve-private-cloud/variables.tf 2>/dev/null || \
  sed -i '/variable "region" {/a\  default = "australia-southeast1"' modules/gcve-private-cloud/variables.tf
fi

# 14. Cloud NAT - Set default region
echo "Customizing net-cloudnat module..."
if [ -f "modules/net-cloudnat/variables.tf" ]; then
  sed -i '/variable "region" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/net-cloudnat/variables.tf 2>/dev/null || \
  sed -i '/variable "region" {/a\  default = "australia-southeast1"' modules/net-cloudnat/variables.tf
fi

# 15. VPN HA - Set default region
echo "Customizing net-vpn-ha module..."
if [ -f "modules/net-vpn-ha/variables.tf" ]; then
  sed -i '/variable "region" {/,/^}/s/default\s*=.*/default = "australia-southeast1"/' modules/net-vpn-ha/variables.tf 2>/dev/null || \
  sed -i '/variable "region" {/a\  default = "australia-southeast1"' modules/net-vpn-ha/variables.tf
fi

# 16. Firewall Policy - Set default regions in factory
echo "Customizing net-firewall-policy module..."
if [ -f "modules/net-firewall-policy/variables.tf" ]; then
  cat >> modules/net-firewall-policy/variables.tf << 'EOF'

# 1QLabs default regions for firewall policies
variable "default_policy_regions" {
  description = "Default regions for regional firewall policies"
  type        = list(string)
  default     = ["australia-southeast1", "australia-southeast2"]
}
EOF
fi

echo "✅ 1QLabs customizations applied successfully!"
echo ""
echo "Summary of changes:"
echo "  - Set default billing account: $BILLING_ACCOUNT"
echo "  - Set default organization ID: $ORG_ID"
echo "  - Set default prefix: $PREFIX"
echo "  - Set default regions: $PRIMARY_REGION, $SECONDARY_REGION"
echo "  - Added default labels for 1QLabs resources"
echo ""
echo "These defaults can be overridden when using the modules."