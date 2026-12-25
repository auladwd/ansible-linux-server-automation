# AWS EC2 setup for this project

Two small Ubuntu instances are enough. The whole exercise fits in the
AWS Free Tier / a few cents if you terminate the instances when done.

1. **Launch instances** (EC2 console):
   - AMI: Ubuntu Server 24.04 LTS
   - Type: `t3.micro` (or `t2.micro`)
   - Count: 2, name them `ansible-web1` and `ansible-web2`
   - Key pair: create or reuse one, download the `.pem` file
2. **Security group** (one group for both):
   - SSH (22): **My IP only** - never `0.0.0.0/0`
   - HTTP (80): anywhere (so you can open the page)
   - HTTPS (443): anywhere
3. **On your WSL Ubuntu terminal:**
   ```bash
   mkdir -p ~/.ssh
   cp /mnt/c/Users/<you>/Downloads/ansible-key.pem ~/.ssh/
   chmod 400 ~/.ssh/ansible-key.pem
   ssh -i ~/.ssh/ansible-key.pem ubuntu@<public-ip>   # accept host key once
   ```
4. Copy the inventory example, put both public IPs in `inventory/hosts.ini`.
5. Run `make ping`, then `make check`, then `make deploy`.
6. Open `http://<public-ip>` in a browser - each server shows its own hostname.
7. **Clean up:** terminate both instances in the EC2 console when finished
   so they do not keep billing.
