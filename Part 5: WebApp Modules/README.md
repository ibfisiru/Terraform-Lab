## - Modules:
		○ A module is basically a container for taking multiple resources that were defined in a terraform config and bundling them in a re-usable fashion
		○ Modules consist of a collection of the .tf or .tf.json files, kept together in a single directory
		○ Modules allow you to re-use these configurations across projects or even share them to other developers
			§ App developers can then use these to deploy their specific apps without having full knowledge of the infrastructure side of things
		○ For the web app:
			§ The main .tf file will be broken up by domain (compute, storage, networking, etc.) to create a module

## Types of Modules:
		○ Root Module:
			§ This is the default module. Its every .tf file in the main working directory
		○ Child Module:
			§ These are separate modules that you can reference from the root module
			
## Module Sources: Module can come in through a variety of ways:
		A) Local paths:
			§ If they are all in the same file system. You can have a 'directory A' and a 'directory b' and reference them among each other
			§ To reference: Use a relative path from root module to where child module lives
				module "webApp" {
					source = "…/WebApp"
					}
				
		B) Terraform Registry
    
		C) GitHub:
			§ You can reference these modules via a GitHub URL
			§ You can reference using HTTPS or SSH
		D) Bitbucket:
		E) Generic Git, Mercurial Repos
		F) HTTP URLs
		G) S3 buckets
		H) GCS buckets

## Best Practices On What Makes A Module Good?
		1) It raises the abstraction level from the base resource types
			§ For example: You take a group of resources that SHOULD be logically grouped and are useable with a few input variables
		2) Groups resources in a logical fashion:
			§ Like the web App example
		3) Exposes input variables:
			§ This allows modules to be customized based on use case
		4) Provides Useful default values:
			§ This way if uses (developers) don’t know what values to use, the default values work fine
    5) Returns outputs to make further integrations possible


## Turning The Web App From Part 3 Into Modules
	1) Create A Directory Named 'WebAppModule' & break down The 'WebAppVariables.tf' file from step 3, into multiple files based on domain. The domain files will be for:
		A) Compute
		B) Database
		C) Networking
		D) Outputs
		E) Storage
		F) Variables
		G) Main.tf (To the required AWS provider definition)
	2) Create another directory named "DeployWebAppModule' and update the 'WebAppVariables.tf' file from step 3 To allow for multiple deployments of the web app
