Ran list workspace and project files

Error: API error (attempt 1): transport error (Unavailable, HTTP 503): No capacity available for model gemini-helium-medium on the server: UNAVAILABLE (code 503): No capacity available for model gemini-helium-medium on the server (Error ID: 66e2f970-ce39-4200-bf2e-2549972d86d5-4-2010)

Error: API error (attempt 2): transport error (Unavailable, HTTP 503): No capacity available for model gemini-helium-medium on the server: UNAVAILABLE (code 503): No capacity available for model gemini-helium-medium on the server (Error ID: 66e2f970-ce39-4200-bf2e-2549972d86d5-5-2010)

Analyzed README.md:L1-135
Analyzed ansible.cfg:L1-10
Analyzed .ansible-lint:L1-6
Analyzed .gitignore:L1-11
Analyzed Makefile:L1-25
Analyzed requirements.yml:L1-4
Analyzed ansible-ci.yml:L1-32
Analyzed AWS-SETUP.md:L1-26
Analyzed TROUBLESHOOTING.md:L1-10
Analyzed check-idempotency.sh:L1-19
Analyzed hosts.ini.example:L1-12
Analyzed all.yml:L1-35
Analyzed vault.yml.example:L1-6
Analyzed site.yml:L1-11
Analyzed hardening.yml:L1-6
Analyzed web.yml:L1-6
Analyzed docker.yml:L1-6
Analyzed verify.yml:L1-26
Analyzed main.yml:L1-82
Analyzed main.yml:L1-10
Analyzed jail.local.j2:L1-9
Analyzed sshd-hardening.conf.j2:L1-9
Analyzed main.yml:L1-83
Analyzed main.yml:L1-55
Analyzed main.yml:L1-5
Analyzed index.html.j2:L1-21
Analyzed site.conf.j2:L1-17
Ran check git repo and folder structure

Error: API error (attempt 1): transport error (Unavailable, HTTP 503): No capacity available for model gemini-helium-medium on the server: UNAVAILABLE (code 503): No capacity available for model gemini-helium-medium on the server (Error ID: 66e2f970-ce39-4200-bf2e-2549972d86d5-42-2010)

আমি `ansible-linux-server-automation` প্রজেক্টের সবগুলো ফাইল দেখেছি। প্রজেক্টটি **কোডগতভাবে সম্পূর্ণ প্রস্তুত** — আলাদা কোনো মিসিং ফাইল নেই। তবে চালানোর আগে কিছু গুরুত্বপূর্ণ সেটআপ ও সতর্কতা মানতে হবে।

---

### ১. প্রজেক্টের বর্তমান কাঠামো ও ফাইলসমূহ

প্রজেক্টের আসল রুট ফোল্ডারটি এখন ডাবল-নেস্টেড অবস্থায় আছে:
`E:\DevOps\DevOps_Practice\ansible-linux-server-automation\ansible-linux-server-automation\`

প্রধান ফাইলগুলোর সারসংক্ষেপ:
- **কনফিগারেশন ও অটোমেশন**: [ansible.cfg](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/ansible.cfg), [requirements.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/requirements.yml), [Makefile](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/Makefile), [.ansible-lint](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/.ansible-lint), [.gitignore](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/.gitignore), [README.md](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/README.md)
- **Inventory ও Variables**:
  - [hosts.ini.example](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/inventory/hosts.ini.example) (কপি করে আসল `hosts.ini` বানাতে হবে)
  - [all.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/inventory/group_vars/all.yml) (টাইমজোন `Asia/Dhaka`, `deploy` ইউজার, পোর্ট `22/80/443`, Nginx ও Docker সেটিংস)
  - [vault.yml.example](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/inventory/group_vars/vault.yml.example) (Ansible Vault টেমপ্লেট)
- **Playbooks**: [site.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/playbooks/site.yml) (সব রোল একসাথে), [hardening.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/playbooks/hardening.yml), [web.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/playbooks/web.yml), [docker.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/playbooks/docker.yml), [verify.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/playbooks/verify.yml)
- **Roles**:
  - **`common`** ([tasks/main.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/common/tasks/main.yml)): টাইমজোন সেট, বেস প্যাকেজ, `deploy` ইউজার ও SSH key, SSH hardening drop-in ([sshd-hardening.conf.j2](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/common/templates/sshd-hardening.conf.j2)), UFW ফায়ারওয়াল, `fail2ban` ([jail.local.j2](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/common/templates/jail.local.j2))
  - **`nginx`** ([tasks/main.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/nginx/tasks/main.yml)): Nginx ইনস্টল, সিকিউরিটি হেডারসহ সাইট কনফিগ ([site.conf.j2](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/nginx/templates/site.conf.j2)), ডাইনামিক হোমপেজ ([index.html.j2](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/nginx/templates/index.html.j2)), `nginx -t` ভ্যালিডেশন ও reload handler
  - **`docker`** ([tasks/main.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/docker/tasks/main.yml)): অফিসিয়াল Docker repo থেকে Engine ও Compose plugin ইনস্টল, `docker` সার্ভিস চালু, ইউজারদের `docker` গ্রুপে যুক্ত করা ও ভার্সন চেক
- **CI ও স্ক্রিপ্ট**: [ansible-ci.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/.github/workflows/ansible-ci.yml), [check-idempotency.sh](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/scripts/check-idempotency.sh)
- **ডকুমেন্টেশন**: [AWS-SETUP.md](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/docs/AWS-SETUP.md), [TROUBLESHOOTING.md](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/docs/TROUBLESHOOTING.md)

---

### ২. ধাপে ধাপে সম্পন্ন করার গাইডলাইন

> **গুরুত্বপূর্ণ:** Ansible কন্ট্রোল নোড সরাসরি Windows PowerShell-এ চলে না। নিচের সব কমান্ড **WSL Ubuntu** টার্মিনালে চালাতে হবে।

#### ধাপ ১: WSL Ubuntu সেটআপ ও ডিপেনডেন্সি ইনস্টল
WSL Ubuntu ওপেন করে চালান:
```bash
sudo apt update && sudo apt install -y ansible make python3-pip
pip3 install --user ansible-lint   # বা venv ব্যবহার করে
```
প্রজেক্ট ফোল্ডারে যান (WSL-এ `E:` ড্রাইভ সাধারণত `/mnt/e/` হয়):
```bash
cd /mnt/e/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation
make deps
```
*(এটি `community.general >= 9.0.0` কালেকশন ইনস্টল করবে।)*

#### ধাপ ২: লোকাল Syntax ও Lint চেক
AWS-এ যাওয়ার আগেই লোকালি ভ্যালিডেট করে নিন:
```bash
make syntax
make lint
```
*(কোনো এরর না এলে বুঝবেন প্লেবুকগুলোর সিনট্যাক্স ও লিন্ট ঠিক আছে।)*

#### ধাপ ৩: AWS EC2 ইনস্ট্যান্স তৈরি
[AWS-SETUP.md](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/docs/AWS-SETUP.md) অনুযায়ী:
1. **২টি EC2 ইনস্ট্যান্স** লঞ্চ করুন:
   - AMI: `Ubuntu Server 24.04 LTS`
   - Instance type: `t3.micro` (অথবা `t2.micro`)
   - নাম: `ansible-web1`, `ansible-web2`
   - Key pair: নতুন `.pem` তৈরি করে ডাউনলোড করুন (বা আগেরটি ব্যবহার করুন)
2. **Security Group** (দুইটিতেই একই):
   - SSH (`22`): **My IP** (কখনো `0.0.0.0/0` নয়)
   - HTTP (`80`): `0.0.0.0/0`
   - HTTPS (`443`): `0.0.0.0/0`

#### ধাপ ৪: SSH Key কপি ও প্রথম কানেকশন
Windows ড্রাইভে `chmod 400` ঠিকমতো কাজ করে না, তাই `.pem` ফাইলটি WSL-এর `~/.ssh/` ফোল্ডারে কপি করুন:
```bash
mkdir -p ~/.ssh
cp /mnt/c/Users/<আপনার-ইউজারনেম>/Downloads/ansible-key.pem ~/.ssh/ansible-key.pem
chmod 400 ~/.ssh/ansible-key.pem

# প্রথমবার ম্যানুয়ালি কানেক্ট করে host key accept করুন (দুই সার্ভারেই)
ssh -i ~/.ssh/ansible-key.pem ubuntu@<web1-public-ip>
exit
ssh -i ~/.ssh/ansible-key.pem ubuntu@<web2-public-ip>
exit
```

#### ধাপ ৫: Inventory ও Variables আপডেট
```bash
cp inventory/hosts.ini.example inventory/hosts.ini
nano inventory/hosts.ini
```
দুইটি EC2-এর Public IP বসান:
```ini
[webservers]
web1 ansible_host=<web1-public-ip>
web2 ansible_host=<web2-public-ip>

[webservers:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/ansible-key.pem
ansible_python_interpreter=/usr/bin/python3
```
*(ঐচ্ছিক)* আপনি যদি `deploy` ইউজার দিয়েও SSH লগইন করতে চান, তাহলে `~/.ssh/id_ed25519.pub` এর কনটেন্ট [all.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/inventory/group_vars/all.yml) ফাইলের `deploy_ssh_public_key:`-এ পেস্ট করুন।

*(ঐচ্ছিক)* Vault প্র্যাকটিসের জন্য:
```bash
cp inventory/group_vars/vault.yml.example inventory/group_vars/vault.yml
ansible-vault encrypt inventory/group_vars/vault.yml
```
*(`.gitignore`-এর কারণে `hosts.ini` ও `vault.yml` গিট-এ কমিট হবে না।)*

#### ধাপ ৬: প্লেবুক রান, ভেরিফিকেশন ও Idempotency প্রমাণ
```bash
# ১. কানেক্টিভিটি টেস্ট (সবুজ SUCCESS + pong আসবে)
make ping

# ২. ড্রাই-রান প্রিভিউ (আগে চেক করুন)
make check

# ৩. সম্পূর্ণ ডিপ্লয়মেন্ট (common + nginx + docker)
make deploy

# ৪. অটোমেটেড ভেরিফিকেশন (HTTP 200 ও Docker ভার্সন)
make verify

# ৫. Idempotency প্রমাণ (দ্বিতীয় রানে changed=0 হবে)
chmod +x scripts/check-idempotency.sh
make idempotency
```
আলাদাভাবে শুধু একটি রোল চালাতে চাইলে ট্যাগ ব্যবহার করতে পারেন:
```bash
ansible-playbook playbooks/site.yml --tags nginx
```
ব্রাউজারে `http://<web1-public-ip>` ও `http://<web2-public-ip>` ওপেন করুন — প্রতিটি পেজে আলাদা হোস্টনেম দেখা যাবে। চাইলে `curl http://<web1-public-ip>` দিয়েও চেক করতে পারেন।

#### ধাপ ৭: GitHub ও CI ভেরিফাই
1. প্রজেক্টটি GitHub-এ পুশ করুন (এখন ফোল্ডারটিতে `.git` নেই, তাই `git init` ও রিমোট যোগ করে পুশ করতে হবে)।
2. পুশ করার আগে `git status` দিয়ে নিশ্চিত হোন `inventory/hosts.ini` বা কোনো `.pem` ফাইল স্টেজ হয়নি।
3. GitHub-এর **Actions** ট্যাবে গিয়ে দেখুন `Ansible CI` ওয়ার্কফ্লো (syntax-check + `ansible-lint`) সবুজ (pass) হয়েছে কি না।
4. পোর্টফোলিওর জন্য `make idempotency` (changed=0) এবং ব্রাউজারে দুই সার্ভারের পেজের স্ক্রিনশট `README.md`-তে যোগ করতে পারেন।

#### ধাপ ৮: AWS ক্লিনআপ
কাজ শেষ হলে বিল এড়াতে AWS EC2 কনসোল থেকে **`ansible-web1` এবং `ansible-web2` Terminate** করে দিন।

---

### ৩. কোড রিভিউতে পাওয়া কয়েকটি গুরুত্বপূর্ণ সতর্কতা (Gotchas)

1. **ডাবল-নেস্টেড ফোল্ডার**: এখন ফোল্ডারটি `ansible-linux-server-automation/ansible-linux-server-automation/` ভেতরে আছে। `git init` করার আগে চাইলে ভেতরের ফাইলগুলো এক ধাপ ওপরে নিয়ে এসে পরিষ্কার করতে পারেন।
2. **CRLF বনাম LF (`check-idempotency.sh`)**: Windows-এ ফাইল থাকায় WSL-এ `make idempotency` চালাতে গিয়ে `\r` এরর এলে চালান:
   ```bash
   sed -i 's/\r$//' scripts/check-idempotency.sh
   chmod +x scripts/check-idempotency.sh
   ```
3. **`docker.yml` একা চালানো**: [playbooks/docker.yml](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/playbooks/docker.yml) চালালে এটি `docker_users` লিস্টে থাকা `deploy` ইউজারকে `docker` গ্রুপে যোগ করতে চায়। তাই `common` রোল (যা `deploy` ইউজার তৈরি করে) আগে না চালালে `docker.yml` ফেল করবে। প্রথমবার সবসময় `make deploy` (`site.yml`) চালান।
4. **ফ্রেশ সার্ভারে `make check` (`--check --diff`)**: Nginx বা Docker ইনস্টল না থাকা ফ্রেশ Ubuntu সার্ভারে `--check` চালালে `apt` ইনস্টল আসলে হয় না, ফলে কিছু সার্ভিস/টেমপ্লেট টাস্ক ফেল দেখাতে পারে — এটি স্বাভাবিক। `make deploy`-এর পর `make check` ও `make idempotency` ক্লিনভাবে চলবে।
5. **`ChallengeResponseAuthentication` warning**: Ubuntu 24.04 (OpenSSH 9.6)-এ [sshd-hardening.conf.j2](file:///e:/DevOps/DevOps_Practice/ansible-linux-server-automation/ansible-linux-server-automation/roles/common/templates/sshd-hardening.conf.j2)-এর `ChallengeResponseAuthentication no` ডিপ্রেটেড (নতুন নাম `KbdInteractiveAuthentication no`)। এটি সাধারণত শুধু warning দেয়, তবে পরিষ্কার রাখার জন্য আপডেট করে নেওয়া ভালো।

আপনি চাইলে আমি এখনই `ChallengeResponseAuthentication` → `KbdInteractiveAuthentication` আপডেট করে দিতে পারি বা `inventory/hosts.ini` তৈরিতে সাহায্য করতে পারি। কোন ধাপ থেকে শুরু করতে চান?