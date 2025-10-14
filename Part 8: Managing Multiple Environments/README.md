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

	- Note On File Structure Usage:
		○ As your environment grows and gets more complex. Best practice is to break the environments down even further based on domain. So you would have for example:
			§ Moduledirectory
				□ DevEnvironmentDirectory
					® devComputeDirectory
					® devNetworkingDirectory
				□ Each of the domain directories would have the .tf and .tfvars file for that domain
<img width="610" height="1350" alt="image" src="https://github.com/user-attachments/assets/dd81081d-fb6a-4afa-8a0d-16c971e605f3" />
