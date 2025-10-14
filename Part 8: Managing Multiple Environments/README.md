## There are 2 main approaches to manage multiple environments:
		
## 1) Workspaces:
			§ Where you have multiple named sections within a SINGLE backend
			§ You basically have different state files in the backend
			§ Pros And Cons:
				□ Easy to use
				□ Convenient
				□ Minimizes code duplication
				□ Prone to human error (You can forget which workspace you're in when making changes)
				□ State files are all stored in the same backend
				□ From looking at the codebase, you cant tell what's deployed where
			§ Command To Switch Workspaces:
				Terraform workspace list


## Setting Up Workspaces Option:
	A)  Create a 'workspaces' directory that contains the webApp.tf file.
		§ Similar to the step used in section 7 where a separate directory contains the main.tf file that will actually run the modules
		§ This file includes a new LOCAL variable so you can name the environment
		§ The local variable is referenced within the INPUTS section
		§ The environment is also appended to certain resources so you know where they are applied. These resources are:
		□ The bucket name
		□ DB name

	B) Initialize with:
			'terraform init' 
		
	C) List the terraform environments:
		1) 'terraform workspace list'
			□ The one you're currently in has a star (*) next to the name
			□ If the only one shown is 'default' then you need to create an environment
			
	D) Create an environment:
			terraform workspace new <NameOfEnv> 
				
	E) Confirm the environment is created AND that you are in it
			'terraform workspace list' 
				
	F) Run the 'terraform apply' command to deploy within THAT environment
				
				
	2) Create A PRODUCTION Environment:
		- Create the production workspace:
			'terraform workspace new production'
			
		- Confirm you're using the production environment:
			§ 'terraform workspace list' 
		
		- Run the apply command:
			§ This will deploy the web app in the NEW production workspace BUT with the variables for that workspace
			
	3) Delete the deployment from EACH workspace
		terraform workspace select staging
		terraform destroy
		
		terraform workspace select production
		terraform destroy



				
			
## 2) File Structure:
			§ Where a directory layout provides separation, and modules provide re-use
			§ You have 1 main directory, like the modules directory, and it contains the directories tied to each environment
			§ Pros & Cons:
				□ Isolation of backends. Since each environment is in its own subdirectory
				□ Better security
				□ Less of a chance of human error
				□ Codebase fully represents the deployed state. You can see the variables used in each environment
				□ Multiple terraform apply commands are required. You need to do this in each subdirectory to apply deployments or changes
				□ More code duplications

	Note On File Structure Usage:
	○ As your environment grows and gets more complex. Best practice is to break the environments down even further based on domain. So you would have for example:
			§ Moduledirectory
				□ DevEnvironmentDirectory
					® devComputeDirectory
					® devNetworkingDirectory
			§ Each of the domain directories would have the .tf and .tfvars file for that domain

## Setting Up File Structure Option:
	○ You need a directory for each environment
		§ Staging
		§ Production
	○ You also need a directory for the global variables (Variables that remain the same across the environments)
