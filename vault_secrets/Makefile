all:
	@make login
	@make filler

login:
	vault login -address=http://127.0.0.1:8200 $(shell cat ./vault_token.txt)

filler:
	slu vault filler
