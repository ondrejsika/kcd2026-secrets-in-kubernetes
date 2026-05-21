# kcd2026-secrets-in-kubernetes

## Slides

<https://docs.google.com/presentation/d/1KowObrgwG6lVClSaIt-gOB-5NKUwm27LO1F56bs8hmg/edit>

## Setup cluster

```
minikube start --driver=docker --ports=80:80,443:443
```

## Install Vault

```
cd vault_k8s
helm upgrade --install \
  vault \
  --repo https://helm.releases.hashicorp.com vault \
  --namespace vault \
  --create-namespace \
  -f ./vault.values.yaml
```

## Vault init and unseal

```
cd vault_k8s
slr vault-init-unseal
```

## Setup Vault using Terraform

```
cd vault_terraform
terraform init
terraform apply -auto-approve
```

## Create Secrets

```
cd vault_secrets
vault login -address=http://127.0.0.1:8200
slu vault filler
```

## Install external secrets

```
helm install external-secrets external-secrets \
  --repo https://charts.external-secrets.io \
  --namespace external-secrets \
  --create-namespace
```

## Try examples

```
kubectl create ns postgres
kubectl create ns example1
kubectl create ns example2
```

```
kubectl apply -n postgres -f example/postgres
```

```
kubectl get -n postgres secretstore,externalsecret,secret
```

```
kubectl apply -n example1 -f example/counter
```

```
kubectl apply -n example2 -f example/counter
```
