## Methods to test terraform code to ensure its high quality and performing as expected

## Understanding Code Rot:
		○ Code rot is concept that overtime things change about your underlying systems and that if you don’t test/change code, it can lead to degradation due to a number of reasons like:
			§ Out of band changes
				□ Deployments in terraform then changes in UI
			§ Unpinned changes:
				□ No versions are defined of providers. If provider is upgraded this can cause issues
			§ Deprecated dependencies
			§ Unapplied changes:
				□ Changes are made to terraform code but they are NOT applied
				□ This leads to config mismatched between the state file and config file
		○ These issues can be avoided by TESTING code
		
## Methods to test code:
		A) Static Checks: Scan code base with tools
			§ Built-In Tools: Commands you can run
				□ 'terraform fmt' 
					® This will check for issues with indentation for example and make changes
					® Use 'terraform fmt -check' to check if issues exist
				□ 'terraform validate'
				□ 'terraform plan'
				□ Custom validation rules
			§ External Static Check Tools:
				□ Tflint
				□ Checkov, tfsec, terrascan, terraform-compliance, snyk
				□ Enterprise ONLY:
					® Terraform sentinal:
						◊ Validates security/compliance configurations
			
		B) Manual Testing
			- terraform init
			- terraform plan: 
				- This command should be run periodically to see what changes were made either via terraform or UI
		- terraform apply
		- terraform destroy
				□ You can also put these in a BASH script and run them
			
			
		C) Automated Testing:
			- Terratest
