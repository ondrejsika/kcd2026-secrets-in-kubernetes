install:
	@slu check kubernetes_context -p minikube
	helm upgrade --install \
		vault \
		--repo https://helm.releases.hashicorp.com vault \
		--namespace vault \
		--create-namespace \
		-f ./vault.values.yaml

init-and-unseal:
	@slu check kubernetes_context -p minikube
	slr vault-init-unseal

unseal:
	@slu check kubernetes_context -p minikube
	slu vault unseal-from-file --file ./vault_keys.json
