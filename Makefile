vault-install:
	@make -C vault_k8s install

vault-init-and-unseal:
	@make -C vault_k8s init-and-unseal

vault-unseal:
	@make -C vault_k8s unseal

vault-secrets:
	@make -C vault_secrets

vault-terraform:
	@make -C vault_terraform

external-secrets-install:
	@slu check kubernetes_context -p minikube
	helm install external-secrets external-secrets \
		--repo https://charts.external-secrets.io \
		--namespace external-secrets \
		--create-namespace
