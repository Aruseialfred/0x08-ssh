#!/usr/bin/env bash
# Creates a 4096-bit RSA SSH key pair named school in ~/.ssh protected by the passphrase betty
mkdir -p ~/.ssh
chmod 700 ~/.ssh
ssh-keygen -t rsa -b 4096 -f ~/.ssh/school -N "betty"
