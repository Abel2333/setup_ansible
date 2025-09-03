#!/usr/bin/env bash
cd "$(dirname "$0")"/..
ansible-playbook -i inventory/hosts.ini playbooks/site.yml
