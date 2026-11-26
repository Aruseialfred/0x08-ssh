# Zero-Trust SSH Onboarding for SecurePay

This repository contains Bash scripts and a Puppet manifest to configure secure, passwordless SSH key-based authentication to SecurePay's staging infrastructure.

## Files and Usage

- `0-create_ssh_key_pair.sh` — Run `./0-create_ssh_key_pair.sh` to generate a 4096-bit RSA key pair (`~/.ssh/school` and `~/.ssh/school.pub`) protected by the passphrase `betty`.
- `1-submit_public_key.sh` — Run `./1-submit_public_key.sh` to display `~/.ssh/school.pub` with a reminder never to share the private key.
- `2-use_a_private_key.sh` — Run `./2-use_a_private_key.sh` to connect to the staging server as `alfreda` using `~/.ssh/school`.
- `3-ssh_config.sh` — Run `./3-ssh_config.sh` to configure `~/.ssh/config` to use `~/.ssh/school` and disable password authentication.
- `100-puppet_ssh_config.pp` — Run `puppet apply 100-puppet_ssh_config.pp` to enforce `~/.ssh/config` settings using Puppet.

## Security Notice

Private keys (`~/.ssh/school`) are never stored or committed to this repository.
