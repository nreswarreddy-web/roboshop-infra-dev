locals {
 
  catalogue_sg_id  = data.aws_ssm_parameter.catalogue_sg_id.value
  private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
  common_name = "${var.project}-${var.environment}"
  ami_id = data.aws_ami.joindevops.id

  common_tags = {
    Project     = var.project
    Environment = var.environment
    Terraform   = "true"
  }

}



# public_subnet_id - we are split the values using , in terraform it will show as spilt the values