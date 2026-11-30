
# AWS Static Website Hosting

## Description

A simple static website hosted on Amazon S3 and managed using Terraform.

The project uses LocalStack as a local AWS testing environment, allowing infrastructure to be provisioned and tested locally before deploying to real AWS.

The infrastructure is managed through a reusable Terraform module shared between the LocalStack and AWS environments.

A reusable Terraform module is shared between two independent environments:

- **LocalStack:** Local infrastructure development and testing.
- **AWS:** Real AWS infrastructure deployment and testing.

Both environments use the same Terraform module without duplicating infrastructure definitions.

## Architecture

![Architecture Diagram](./diagrams/diagram1.png)

## Infrastructure Overview

The project provisions the following AWS resources:

- **S3:** Website bucket configured for static website hosting.
- **S3 Website Configuration:** Defines the index and error documents.
- **S3 Public Access Block:** Configures public access settings.
- **S3 Bucket Policy:** Allows public read access to website objects.
- **S3 Objects:** Uploads the HTML website files.

The bucket is configured for static website hosting with:
- `index.html` as the homepage.
- `error.html` as the custom error document.

## Technologies Used

- Terraform
- AWS
- Amazon S3
- LocalStack (Docker)
- AWS CLI
- HTML

## Deployment

### Prerequisites

- Terraform installed (version 1.11 or later).
- Docker and LocalStack for local testing.
- AWS account for the AWS deployment.
- AWS CLI installed.
- AWS CLI profile configured for the AWS environment.

### Initialize Terraform

Terraform commands must be executed from the appropriate environment directory.

For LocalStack:

```bash
cd environments/localstack
```

For AWS:

```bash
cd environments/aws
```

Initialize Terraform:

```bash
terraform init
```

### Validate the configuration

```bash
terraform fmt -recursive
terraform validate
```

### Review the execution plan

```bash
terraform plan
```

### Deploy the infrastructure

```bash
terraform apply
```

Review the proposed changes and confirm by typing `yes`.

## Testing

After deployment, retrieve the Terraform outputs if needed:

```bash
terraform output
```

### LocalStack

List the objects uploaded to S3:

```bash
aws --endpoint-url=http://localhost:4566 \
  s3 ls s3://<bucket_name>
```

Test the homepage:

```bash
curl -i \
  -H "Host: <bucket_name>.s3-website.localhost.localstack.cloud" \
  http://localhost:4566/
```

Test the custom error page:

```bash
curl -i \
  -H "Host: <bucket_name>.s3-website.localhost.localstack.cloud" \
  http://localhost:4566/nonexistent
```

Replace `<bucket_name>` with the bucket name returned by Terraform.

### AWS

List the objects uploaded to S3:

```bash
aws s3 ls s3://<bucket_name> --profile_name terrraform-lab
```

Test the homepage with browser or cmd:

```text
http://<website_endpoint>
```

or

```bash
curl -i http://<website_endpoint>
```

Test the custom error page:

```bash
curl -I http://<website_endpoint>/nonexistent
```

Replace `<bucket_name>` with the bucket name returned by Terraform.
Replace `<website_endpoint>` with the website endpoint returned by Terraform.

## Infrastructure State

Inspect the resources managed by Terraform:

```bash
terraform state list
```

Each environment maintains its own Terraform state, keeping LocalStack and AWS infrastructure independent.

## Cleanup

After testing, remove the infrastructure if it is no longer needed:

```bash
terraform destroy
```

Confirm the operation by typing `yes`.

The S3 bucket is configured with `force_destroy = true` to allow Terraform to remove the bucket and its uploaded objects.

## Cost Considerations

This project is intended for temporary demonstration purposes.

- **LocalStack:** Local testing does not create AWS infrastructure charges.
- **AWS:** S3 storage, requests and other applicable usage may incur charges.
- Resources should be destroyed after testing to avoid unnecessary costs.

## Security Considerations

- The S3 bucket allows public read access to website objects.
- The configuration is intended for a disposable static website demonstration.
- No sensitive information should be stored in the website bucket.
- HTTP is used for the current S3 website endpoint; HTTPS is not configured.
- CloudFront and ACM are planned as a future enhancement to introduce HTTPS and private S3 origin access.
