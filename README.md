# Ansible Linux Server Automation

![CI](https://github.com/auladwd/ansible-linux-server-automation/actions/workflows/ansible-ci.yml/badge.svg)

Configure and harden Ubuntu web servers end to end with Ansible — from a
WSL Ubuntu control node to AWS EC2 targets. One command turns a fresh
instance into a hardened server running Nginx and Docker, and running it
again changes nothing.

## The problem

Setting up a Linux server by hand — users, SSH hardening, firewall,
fail2ban, Nginx, Docker — is slow, inconsistent between machines, and easy
to get wrong in ways that only show up later (a forgotten firewall rule, a
password login left enabled). This project codifies that baseline as
idempotent Ansible roles so every server comes out identical and auditable.

## Architecture

```mermaid
flowchart LR
    subgraph Control["Control node (WSL Ubuntu)"]
        A[Ansible playbooks + roles]
    end
    subgraph AWS["AWS EC2 (Ubuntu 24.04)"]
        B[web1<br/>Nginx + Docker]
        C[web2<br/>Nginx + Docker]
    end
    A -- SSH, key-only --> B
    A -- SSH, key-only --> C
    U[Browser] -- HTTP 80 --> B
    U -- HTTP 80 --> C
```

## What it does

| Role | Responsibility |
|---|---|
| `common` | Timezone, base packages, `deploy` sudo user with SSH key, SSH hardening drop-in (root login and password auth disabled, validated with `sshd -t` before applying), UFW deny-by-default with 22/80/443 allowed, fail2ban SSH jail |
| `nginx` | Installs Nginx, deploys a templated site config with security headers and a per-host templated index page, validates with `nginx -t`, reloads via handler |
| `docker` | Installs Docker Engine + Compose plugin from Docker's official apt repository (GPG keyring, `signed-by`), enables the service, adds users to the `docker` group, verifies versions |

Cross-cutting practices:

- **Idempotent** — a second run reports `changed=0` on every host
  (`make idempotency` proves it).
- **Check mode first** — `make check` shows a `--check --diff` preview
  before anything is applied.
- **Secrets stay out of Git** — real inventory and Vault files are
  git-ignored; only `.example` files are committed. Ansible Vault usage is
  documented in `inventory/group_vars/vault.yml.example`.
- **CI** — GitHub Actions syntax-checks every playbook and runs
  `ansible-lint` on each push and pull request.
- **Tags** — run one slice at a time, e.g.
  `ansible-playbook playbooks/site.yml --tags nginx`.

## Quick start

Prerequisites: Ansible on the control node (WSL Ubuntu works well) and one
or two Ubuntu 24.04 targets reachable over SSH. For AWS, see
[docs/AWS-SETUP.md](docs/AWS-SETUP.md).

```bash
# 1. Install Ansible (WSL Ubuntu)
sudo apt update && sudo apt install -y ansible

# 2. Clone and install the required collection
git clone https://github.com/auladwd/ansible-linux-server-automation.git
cd ansible-linux-server-automation
make deps

# 3. Create your inventory from the example and add your server IPs
cp inventory/hosts.ini.example inventory/hosts.ini
nano inventory/hosts.ini

# 4. Test connectivity, preview, then apply
make ping
make check
make deploy

# 5. Verify both servers answer and Docker is installed
make verify
curl http://<server-ip>
```

Each server serves a page showing its own hostname, rendered from a Jinja2
template — proof the same playbook produced correctly differentiated hosts.

## Repository layout

```
.
├── ansible.cfg
├── requirements.yml            # community.general collection
├── inventory/
│   ├── hosts.ini.example       # copy to hosts.ini (git-ignored)
│   └── group_vars/
│       ├── all.yml             # all tunables in one place
│       └── vault.yml.example   # Ansible Vault pattern
├── playbooks/
│   ├── site.yml                # everything
│   ├── hardening.yml           # common role only
│   ├── web.yml                 # nginx role only
│   ├── docker.yml              # docker role only
│   └── verify.yml              # HTTP + Docker checks
├── roles/
│   ├── common/                 # users, SSH, UFW, fail2ban
│   ├── nginx/                  # site config + templated page
│   └── docker/                 # Docker Engine + Compose
├── scripts/check-idempotency.sh
└── docs/
    ├── AWS-SETUP.md
    └── TROUBLESHOOTING.md
```

## Design decisions

- **SSH hardening as a drop-in** (`/etc/ssh/sshd_config.d/99-hardening.conf`)
  instead of editing the main `sshd_config` — easier to audit, remove, and
  validate before it takes effect.
- **UFW deny-by-default**, with the allowed ports as a variable, so opening
  a new port is a one-line change in `group_vars/all.yml`.
- **Docker from the official repository**, not Ubuntu's `docker.io`
  package, to get current Engine and Compose plugin versions.
- **No secrets in the repo.** Inventory IPs, keys, and Vault files never
  get committed; the `.gitignore` enforces it.

## Screenshots
<img width="962" height="1017" alt="01-ansible-deploy" src="https://github.com/user-attachments/assets/3eebb890-0dc8-42ea-ad0d-9aad73c4559a" />

*First deploy run: PLAY RECAP shows changed=21, failed=0 - the full baseline applied cleanly.*

<img width="956" height="942" alt="02-idempotency-proof" src="https://github.com/user-attachments/assets/e4ca59be-a7b4-4bc8-a4d8-a922ecef390d" />

*Second run (idempotency check): changed=0 - re-running the playbook changes nothing.*

<img width="958" height="1026" alt="03-verify-and-headers" src="https://github.com/user-attachments/assets/578a8538-9b1c-40fe-ab2a-ae1273e52f65" />

*Verification playbook passing, including the HTTP security headers served by Nginx.*

<img width="958" height="620" alt="04-live-web-servers" src="https://github.com/user-attachments/assets/8ab17277-6073-4c5d-96de-84495a619827" />

*Live web server pages served by Nginx on the provisioned EC2 hosts, each showing its own hostname.*



## Cost note

The AWS walkthrough uses two `t3.micro` instances. Terminate them when you
finish the exercise so they do not keep billing.

## Author

Md. Aulad Hossen — Assistant Programmer, Bangladesh Election Commission
Secretariat; DevOps & Cloud Engineering (AWS, Terraform, Kubernetes,
CI/CD). Portfolio: https://auladhossen.com
