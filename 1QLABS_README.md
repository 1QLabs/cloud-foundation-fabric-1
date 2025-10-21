# 1QLabs Fork of Cloud Foundation Fabric

This is 1QLabs' customized fork of Google's Cloud Foundation Fabric, with Australian region defaults and organization-specific configurations.

## 🇦🇺 Why This Fork?

This fork maintains our organization-specific defaults while allowing us to:
1. Pull upstream updates from Google's Cloud Foundation Fabric
2. Apply our customizations consistently across all modules
3. Track our changes separately from upstream
4. Maintain Australian data sovereignty by default

## 📦 What's Different?

### Organization Defaults
- **Organization ID**: `897594266095`
- **Billing Account**: `017E3D-AB09E2-10DFE6`
- **Domain**: `test.1qlabs.ai`

### Regional Defaults
- **Primary Region**: `australia-southeast1` (Sydney)
- **Secondary Region**: `australia-southeast2` (Melbourne)

### Project Defaults
- **Prefix**: `test1q`
- **Default Labels**:
  - `environment: dev`
  - `managed_by: terraform`
  - `domain: test-1qlabs-ai`

## 🔄 Maintaining This Fork

### Initial Setup (Already Done)
```bash
# Fork was created with
gh repo fork GoogleCloudPlatform/cloud-foundation-fabric --clone --org 1QLabs

# Created customization branch
git checkout v38.0.0 -b 1qlabs-customizations

# Applied customizations
./apply-1qlabs-customizations.sh
```

### Pulling Upstream Updates

1. **Fetch latest upstream changes**:
```bash
git fetch upstream
git checkout master
git merge upstream/master
```

2. **Apply to customization branch**:
```bash
git checkout 1qlabs-customizations
git rebase master  # or merge, depending on preference
```

3. **Re-apply customizations if needed**:
```bash
./apply-1qlabs-customizations.sh
```

4. **Test the changes**:
```bash
cd modules/project
terraform init
terraform validate
```

5. **Push updates**:
```bash
git push origin 1qlabs-customizations
```

### Creating Releases

When ready to release a new version with upstream updates:

```bash
# Tag the release
git tag -a v38.0.0-1qlabs-v1 -m "1QLabs customized v38.0.0"
git push origin v38.0.0-1qlabs-v1

# Create GitHub release
gh release create v38.0.0-1qlabs-v1 \
  --title "v38.0.0 with 1QLabs Customizations" \
  --notes "Based on upstream v38.0.0 with Australian defaults"
```

## 🎯 Usage

### From This Fork

```hcl
module "project" {
  source = "github.com/1QLabs/cloud-foundation-fabric-1//modules/project?ref=1qlabs-customizations"
  name   = "my-project"
  # All 1QLabs defaults are automatically applied!
}
```

### Specific Version

```hcl
module "project" {
  source = "github.com/1QLabs/cloud-foundation-fabric-1//modules/project?ref=v38.0.0-1qlabs-v1"
  name   = "my-project"
}
```

## 📝 Customization Details

The `apply-1qlabs-customizations.sh` script modifies the following modules:

### Foundation Modules
- **project** - Billing account, prefix, default labels
- **project-factory** - Billing account, prefix
- **organization** - Organization ID default
- **folder** - Organization ID reference

### Networking Modules
- **net-vpc** - Default regions for subnets
- **net-cloudnat** - Default region
- **net-vpn-ha** - Default region
- **net-firewall-policy** - Default policy regions

### Security Modules
- **kms** - Default location (australia-southeast1)
- **secret-manager** - Default locations (both AU regions)
- **certificate-authority-service** - Default location

### Data Platform Modules
- **bigquery-dataset** - Default location (australia-southeast1)
- **gcs** - Default location and prefix
- **data-catalog-policy-tag** - Default location

### Compute Modules
- **gke-cluster-standard** - Default location
- **gcve-private-cloud** - Default region

## 🔧 Customization Script

The customization script (`apply-1qlabs-customizations.sh`) can be run at any time to re-apply our defaults. It:
1. Updates variable defaults in each module
2. Adds organization-specific configurations
3. Sets Australian regions as defaults
4. Is idempotent (safe to run multiple times)

## 📊 Version Mapping

| Upstream Version | 1QLabs Version | Base Tag | Notes |
|-----------------|----------------|----------|-------|
| v38.0.0 | v38.0.0-1qlabs-v1 | v38.0.0 | Initial fork with AU defaults |

## 🚀 CI/CD Integration

When using in CI/CD pipelines:

```yaml
# GitHub Actions example
- name: Checkout modules
  uses: actions/checkout@v3
  with:
    repository: 1QLabs/cloud-foundation-fabric-1
    ref: 1qlabs-customizations
    path: modules
```

## 📚 Documentation

- [Upstream Documentation](https://github.com/GoogleCloudPlatform/cloud-foundation-fabric)
- [1QLabs Customization Script](./apply-1qlabs-customizations.sh)
- [Module Index](./modules/README.md)

## 🤝 Contributing

1. Always work from the `1qlabs-customizations` branch
2. Keep customizations in the script for repeatability
3. Document any new customizations
4. Test modules after applying changes
5. Tag releases appropriately

## ⚠️ Important Notes

1. **Never modify `master` directly** - it tracks upstream
2. **Always test after rebasing** - upstream changes may conflict
3. **Keep customization script updated** - add new modules as needed
4. **Use semantic versioning** - `upstream-version-1qlabs-vX`

## 📞 Support

For issues with:
- **Customizations**: Contact 1QLabs Infrastructure Team
- **Upstream modules**: Check [Cloud Foundation Fabric Issues](https://github.com/GoogleCloudPlatform/cloud-foundation-fabric/issues)

---

*Maintained by 1QLabs Infrastructure Team*
*Based on Google Cloud Foundation Fabric*