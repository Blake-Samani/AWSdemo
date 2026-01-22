# ==========================================================
# Terraform Deployment Workflow for Lambda + IAM Role
# Fully automated script to initialize, deploy, verify, and destroy resources
# ==========================================================

# Step 0: Navigate to Terraform folder
# Terraform looks for .tf files in the current directory
cd terraform

# Step 1: Initialize Terraform
# Downloads the AWS provider plugin and sets up state tracking
terraform init
# Explanation:
# - Must run before any plan or apply
# - Downloads provider plugins (AWS)
# - Sets up local terraform.tfstate file to track resources

# Step 2: Preview deployment plan
# Shows what Terraform intends to do without applying changes
terraform plan
# Explanation:
# - Compares current infrastructure (state) with Terraform code
# - Shows resources that will be created, changed, or destroyed
# - Safe way to review changes before applying

# Step 3: Apply the deployment
# Actually creates resources in AWS
# Will prompt for confirmation (type 'yes')
terraform apply
# Explanation:
# - Creates IAM role, attaches policy, deploys Lambda
# - Interpolations automatically inject dependencies
# - source_code_hash ensures Lambda redeploys if code changes
# - All changes tracked in terraform.tfstate

# Step 4: Verify outputs
# Shows outputs defined in Terraform (like Lambda ARN)
terraform output
# Explanation:
# - Confirms Lambda function was deployed
# - Useful for verification or feeding into other scripts/modules

# Step 5: Destroy resources (optional, can be run separately)
# Clean up everything created by Terraform
terraform destroy
# Explanation:
# - Reads state file to know what to delete
# - Ensures a clean environment
# - Avoids unnecessary AWS charges
