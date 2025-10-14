		variable "instance_name" {
		  description = "Name Of The EC2 Instance"
		  type        = string
		}
		
		variable "ami" {
		  description = "Amazon machine image to use for ec2 instance"
		  type        = string
		  default     = "ami-0360c520857e3138f" # // us-east-1
		}
		
		variable "instance_type" {
		  description = "The EC2 Instance Type"
		  type        = string
		  default     = "t3.micro"
		}
		
		variable "db_user" {
		  description = "The User Name For The Database"
		  type        = string
		  default     = "tester"
		}
		
		variable "db_pass" {
		  description = "The Password For The Database"
		  type        = string
		  sensitive   = true
}
