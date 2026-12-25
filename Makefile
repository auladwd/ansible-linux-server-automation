.PHONY: deps ping check deploy verify lint syntax idempotency

deps:
	ansible-galaxy collection install -r requirements.yml

ping:
	ansible webservers -m ping

check:
	ansible-playbook playbooks/site.yml --check --diff

deploy:
	ansible-playbook playbooks/site.yml

verify:
	ansible-playbook playbooks/verify.yml

syntax:
	for pb in playbooks/*.yml; do ansible-playbook -i inventory/hosts.ini.example $$pb --syntax-check || exit 1; done

lint:
	ansible-lint

idempotency:
	./scripts/check-idempotency.sh
