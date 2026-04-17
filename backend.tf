terraform { 
	backend "s3" {
		bucket  =  "terraform-state-chaitanya1211"
		key	= "project1/terraform.tfstate"
		region	= "us-east-1"
	}
}
