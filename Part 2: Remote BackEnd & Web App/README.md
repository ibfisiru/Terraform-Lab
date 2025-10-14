## Part 2: Remote Backend Setup & Phase 1 of Web App Deployment
  	The terraform state file is:
      - Terraforms representation of the world
		  - It contains info on ALL resources or data objects that were deployed using terraform 
      - Since it sensitive info, best practice is to not store it locally and instead use a remote backend
      - This example uses an S3 bucket with DynamoDB to store the state file
        * This enables secure collaboration among team member


### AWS S3 + Dynamo DB
    Steps to initialize backend in AWS and manage it with Terraform:
    1) Pprovision s3 bucket and dynamoDB table with local state
    2) Uncomment the remote backend configuration
    3) Reinitialize with `terraform init`:

```
Do you want to copy existing state to the new backend?
  Pre-existing state was found while migrating the previous "local" backend to the
  newly configured "s3" backend. No existing state was found in the newly
  configured "s3" backend. Do you want to copy this state to the new "s3"
  backend? Enter "yes" to copy and "no" to start with an empty state.

  Enter a value: yes 
```


## Web-App Architecture
Generic web application architecture including:
- 2 EC2 instances
- An S3 bucket
- An RDS instance
- A Load balancer
- Route 53 DNS configuration

This example will be refined and improved in later modules.

## Architecture
![](./web-app/architecture.png)
