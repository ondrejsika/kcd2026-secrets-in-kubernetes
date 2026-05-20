all:
	@make terraform-init
	@make terraform-apply

terraform-init:
	terraform init

terraform-apply:
	terraform plan
	terraform apply -auto-approve
