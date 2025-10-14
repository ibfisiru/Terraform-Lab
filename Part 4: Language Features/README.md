## Additional Language Features of Terraform:
## Documentation:
		○ https://developer.hashicorp.com/terraform/language
	
## A) Expressions:
		○ Template strings
			§ Allows you to build strings dynamically
			§ Allows you to reference variables from within a string
		
		○ Operators 
			§ (!, -, *, /, %, >, ==, etc)
				 
			§ Order of operations: 
				!, - # (multiplication by -1)
				*, /, % # (modulo)
				+, - # (subtraction)
				>, >=, <, <= # (comparison)
				==, != # (equality)
				&& # (AND)
				|| # (OR)
				
			
		○ Conditionals:
			§ Condition ? True:false)
			
			§ Example:
				condition ? true_val : false_val
				
				# For example
				var.a != "" ? var.a : "default-a"
				
			
		○ For
			§ Behaves like a 'for loop'
			§  ([for o in var.list : o.id])

		○ Splat:
			§ Lets you take values from a list for example and expand them out
			§ (var.list[*].id)
	
		○ Dynamic Blocks
	
		○ Constraints (Type & Version)
		
		
		
	
	
## B) Functions: Built-in functions that you can use
		○ Numeric
			§ (Math functions that you can do on numbers)
		○ String
		○ Collection
		○ Encoding
		○ Filesystem
		○ Date & Time
			§ You can name things based on the date/time they were created for example
		○ Hash & Crypto:
			§ Lets you generate passwords on the fly
		○ IP Network
		○ Type Conversion
		
		○ Function Examples:
			# Numeric
			abs()
			ceil()
			floor()
			log()
			max()
			parseint() # parse as integer
			pow()
			signum() # sign of number
			
			# string
			chomp() # remove newlines at end
			format() # format number
			formatlist()
			indent()
			join()
			lower()
			regex()
			regexall()
			replace()
			split()
			strrev() # reverse string
			substr()
			title()
			trim()
			trimprefix()
			trimsuffix()
			trimspace()
			upper()
			
		
		
		
		
		
		
## C) Provisioners:
		○ They perform actions locally or remote machines
		○ These are used in conjunction with Terraform
		○ For example, you can provision infrastructure with Terraform, then use Ansible to perform configuration on the deployed resources
		○ Options:
			§ Ansible
			§ Puppet
			§ Chef
		
		
		
		
		
## D) Meta-Arguments:
		○ These are set within the resource section of the terraform file
		
		○ One example of a meta-argument is the 'depends_on' meta-arguments
			§ If a resource depends on another resources depends_on is used
			§ Terraform usually generates a dependency graph based on references to resources that are created
			§ Sometimes you need to generate a depends_on manually within the terraform doc. An example use is when an instance needs to access an S3 bucket, it needs proper permissions to do so
				□ So within the instance section, you can define a role policy that will be provisioned before the instance with:
					Resource "aws_instance" "ec2-instance" {
						ami = "<InstanceAMI>"
						instance_type =  "t3.micro"
						aws_instance_profile = aws_instance_profile
					Depends_on = [
						aws_iam_role_policy.example,
						] 
					}
					
		○ count: 
			§ This is another meta-argument that allows for the creation of multiple resources or modules from a single block
			
			§ Best for provisioning multiple resources that are basically identical
			§ Example:
				Resource aws_instance "server" {
					count = 4
					ami =
					instance_type
					
					tags = {
						Name = "AppServer ${count.index}"
						}
					}
					

		○ for_each:
			§ Like count, allows you to create multiple resources/modules from a single block
			§ But allows for more control to customize each resource, unlike count
			§ Example:
				
				locals {
					subnet_ids = toset ([
						"subnet-123456".
						"subnet-abcdefg",
						])
						}
				Resource "Aws_instance" "webServers"{
					for_each = local.subnet_ids
					ami = 
					instance_type
          subnet_id=each.key
					
					tags = {
						name= "Server ${each.key}"
						}
					}
					
					This will take the two subnet ID's defined in the first block, and assign them to the ec2 instances
					
					
		○ Lifecycle:
			§ This meta-argument lets you control terraform behavior for specified resources
			§ Defined within the resource section of the terraform file
			§ 
			§ Examples:
				□ create_before_destroy: 
					® Helps with zero downtime deployments. So for example it will say, before you destroy this server, create the new one first, then destroy the old one
					® Can be set = to true or false
					
				□ ignore_changes: 
					® Prevents terraform from trying to revert metadata being set elsewhere
					® Sometimes AWS or service you're using, will add metadata to something you provisioned, this  can make it seem like there is a change from what you deployed compared to the original
					
				□ prevent_destroy: 
					® Causes terraform to reject any plan that would destroy the resource
					® For critical resources that CANNOT be deleted
					
				resource "some_resource" "example" {
				  # ...
				
				  lifecycle {
				    create_before_destroy = true
					ignore_changes = [
					tags
					]
				  }
				}

