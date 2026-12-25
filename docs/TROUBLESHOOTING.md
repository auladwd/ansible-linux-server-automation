# Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| `Permission denied (publickey)` | Wrong key path or permissions | `chmod 400 ~/.ssh/ansible-key.pem`; check `ansible_ssh_private_key_file` in `hosts.ini` |
| `Host key verification failed` | First connection to a new instance | SSH in once manually and accept, or remove the old line with `ssh-keygen -R <ip>` after recreating an instance |
| Playbook hangs on first task | Security group does not allow SSH from your IP | EC2 console -> security group -> allow 22 from My IP (your home IP may have changed) |
| `docker: permission denied` after deploy | Group membership needs a new login | Log out of the server and SSH back in |
| Nginx page does not load | Port 80 closed, or UFW order | Check security group allows 80; on the server run `sudo ufw status` |
| Second run still shows `changed=` | A task is not idempotent | Run with `--diff` to see what keeps changing |
