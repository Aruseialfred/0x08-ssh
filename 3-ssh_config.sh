#!/usr/bin/env bash
# Configures ~/.ssh/config with the school alias, ~/.ssh/school key, and disabled password authentication
mkdir -p ~/.ssh
chmod 700 ~/.ssh
cat << 'CONFIG' > ~/.ssh/config
Host school
    HostName 144.217.6.26
    User alfreda
    IdentityFile ~/.ssh/school
    PasswordAuthentication no

Host *
    IdentityFile ~/.ssh/school
    PasswordAuthentication no
CONFIG
chmod 600 ~/.ssh/config
