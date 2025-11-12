provider "aws" {
    region = var.region
}
terraform {
  backend "s3" {
    bucket = "bcmstatedemo3"
    key = "terraform.tfstate"
    region = "eu-north-1"
    
  }
}
module "networking" {
  source = "./modules/networking"  
}