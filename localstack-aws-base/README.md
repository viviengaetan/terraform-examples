Guide
-----

This README will describe the process for having the folder in that state.

1. Base install

   * Install terraform cli
     * https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli

2. Provider

   * Create terraform.tf file
   * Require aws provider (`terraform.tf`)
     * https://registry.terraform.io/providers/hashicorp/aws/latest
   * Run `terraform init`
     * Will download the provider
   * Add a `.gitignore` to ignore the `.terraform` folder
   * Add a `compose.yml` file with Localstack
   * Add a `provider.tf` file to configure the provider with Localstack

3. Backend

   * Add a local backend in the terraform block
     * path = ".state/state/terraform.tfstate"
   * Run `terraform init`
   * Modify the path to ".state/terraform.tfstate"
   * Run `terraform init`
   * Read and note the information
   * Do the migration

4. Resource

   * Create a `main.tf` file
   * Add an `aws_s3_bucket` resource
     * Name the bucket with a direct string `i_am_a_bucket`
   * Run a `terraform plan`
   * Run a `terraform apply`
     * Check the plan and validate
     * This will crash
       * Error: validating S3 Bucket (i_am_a_bucket) name: only lowercase alphanumeric characters and hyphens allowed in "i_am_a_bucket"
   * Change the name to `a-bucket-i-am`
   * Run terraform apply
     * This should crash since we haven't started the localstack
   * Run `docker compose up -d`
   * Run `terraform apply`
   * You can now run `docker compose exec localstack awslocal s3 ls` to see the bucket

# Useful resources

* https://developer.hashicorp.com/terraform/tutorials/aws-get-started/aws-create
* https://docs.aws.amazon.com/fr_fr/prescriptive-guidance/latest/patterns/test-aws-infra-localstack-terraform.html
