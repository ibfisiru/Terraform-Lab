## Part 3: Variables & Outputs:
    ○ Variables you to prevent hard-coding things to make code more flexible
		○ Variable Primitive Types:
			  § String
			  § Number
			  § Boolean
		○ Variable Complex Types:
			§ List (<TYPE>)
			§ set (<TYPE>)
			§ Map  (<TYPE>)
			§ Object({<AFTER NAME >= <TYPE>, …})
			§ Tuple ([<TYPE>, ..])
		
	  ○ When Using Sensitive Data In Variables (For example, you might be passing in a database password)
		  § Make sure to set 'sensitive = true' when DEFINING the variables

## Variable Best Practice:
			§ Declare the variables in a separate file named:
				□ Variables.tf 
				□ This can also be done in the .tf file but its best to separate them out for clarify
			
      § Set the variable VALUES in another file with the:
				□  .tfvars extension
			

## Types Of Variables:
		1) Input Variables:
			§ These are like input parameters for functions in any other coding language. They are referenced using: 
				  var.<Name_of_Variable>
			
			§ Example (To Declare an Input Variable):
				variable "instance_type" {
					Description: "ec2 instances type"
					Type: string
					default: "t2.micro"
					}
					- This will be used to deploy EC2 instances 
			
		2) Local Variables:
			§ These variables are scoped to the related project
			§ CANNOT be called passed in at runtime
			§ Referenced using:
				local.<Local_variable_Name>
			§ Example (To Declare a local variable):
				locals {
					service_name = "My Service"
					Owner = "Admin-Tester"
					} 
					
					
		3) Output variables:
			§ In an analogy to functions, these are the return value
			§ Allow you to take multiple terraform configs and group them together
				□ For example, you take the output of the terraform apply command and return an instance IP address so that a different portion of the terraform config can use it as input and apply it elsewhere
			§ To Declare:
				Output "instance_ip_addr" {
					value = webinstance1.instance.public_ip



## Adding Variables To The Web App From Part 2:
	A) Create a 'variables.tf' file that defines the variables for the EC2 and DB instances. Make sure that for the DB pass section, 'sensitive =true' is set
	B) Create a second file named 'terraform.tfvars', that hold the VALUES of the variables defined in the 'variables.tf'. You can have multiple .tfvars files that contain VALUES of variables.
	C) Create the 'WebApp.tf' file that will actually create the instances. It will call the variables and their values from the files created in steps A and B:
	D) Create an output file that will display the Web and DB instance IPs after they are created:


## NOTE:
	Since the DB username and password are sensitive, you have the option of passing those values in at run time (which is done in this example. db_pass is NOT defined in the terraform.tfvars file so you will be prompted to enter it when running the 'terraform apply' command. In this example, they are defined in the code. To input them at run time, use the following syntax:
		Terraform apply -var="db_user=<UserName" -var="db_pass=<DBPassword> 


	If you have multiple .tfvars files, it will first use the one named 'terraform.tfvars'		
		* To Use a second (Or Another '.tfvars' file, you need to explicitly says so when running the terraform apply command. Syntax is:
			Terraform apply -var-file=</Path_To_Second_tfvars_File>


