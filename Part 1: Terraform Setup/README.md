  ## Setup Terraform: Using Visual Studio Code (Windows)
  	Official installation instructions from HashiCorp: https://learn.hashicorp.com/tutorials/terraform/install-cli

	AWS Terraform provider documentation: https://registry.terraform.io/providers/hashicorp/aws/latest/docs#authentication

## Deployment:
	`./Instance.tf` contains minimal configuration to provision a test EC2 instance.
		1) `aws configure`
		2) `terraform init`
		3) `terraform plan`
		4) `terraform apply`

	
## 1) Install Terraform:
				- Open visual studio code as administrator
				- Install chocolatey extension in visual studio with command:
				    choco install terraform
				- Verify install with command:
            Terrform -help
			
## 2) Authenticate To AWS:
	A) In AWS console, create IAM user and give the user admin permissions it can deploy resources
	B) Install The AWS CLI In Visual Sudio With Command:
				      msiexec.exe /i https://awscli.amazonaws.com/AWSCLIV2.msi
	C) Verify AWS CLI install with command:
				      Run: 	aws --version
	D) Run The AWS Configure Command to setup IAM access:
			Run command: 	aws configure
			 Enter The Access Key ID	Corresponds to the service account created in step 2A (In console -> IAM -> User -> Security Credentials Tab -> Create Access Key
				Access Secret)
			Default: Blank
			Format:	json
	E) Confirm a credentials file was created under the AWS directory. Use command:
      				cd ~/.aws

