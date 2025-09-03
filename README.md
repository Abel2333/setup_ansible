# setup_ansible

An Ansible playbook and role to back up and restore key Gnetoo Portage data.

## Overview

This project automates

- exporting the current `@world` set
- archiving essential `/etc/portage/` files and directories

With these backups you can reliably resotre a Gentoo system's package state and
configuration after a fresh install or migration.

## Features

- Export the output of
  `emerge --quiet-build --nospinner --verbose --depclean --pretend @world`
- Archive selected Portage files and directories:
  - `make.conf`
  - `package.use/`, `package.mask/`, `package.accept_keywords/`,
    `package.license/`, `package.use.unmask/`
  - `repos.conf/`, `binrepos.conf/`
  - `savedconfig/`
- Optional timestamped backups
- Configurable local or remote backup destinations

## Prerequisites

- Control node (where you run Ansible):
  - Python >= 3.8
  - Ansible
  - OpenSSH client
- Managed node (Gentoo host):
  - Gentoo Linux with Portage
  - Python (for Ansible module execution)
  - SSH server
- Internet access (for ebuild sync and remote repositories)

## Usage

1. Clone the repository

   ```bash
   git clone git@github.com:Abel2333/setup_ansible.git
   cd setup_ansible
   ```

2. Adjust inventory and variables
   - Define your Gentoo host in `group_vars/all.yml`
   - Change other variables you need

3. Run the backup playbook

   ```bash
   ansible-playbook playbook.yml --tags backup --ask-become-pass
   ```

4. To restore from a backup archive

   ```bash
   ansible-playbook playbook.yml --tags restore --ask-become-pass
   ```

## Directory Layout

```text
├── LICENSE
├── README.md
├── ansible.cfg
├── group_vars
│   └── all.yml
├── inventory
│   └── hosts.ini
├── playbook.yml
├── roles
│   └── gentoo_backup
│       ├── files
│       ├── tasks
│       │   ├── backup.yml
│       │   ├── main.yml
│       │   └── restore.yml
│       └── vars
│           └── main.yml
└── scripts
    └── wrapper.sh
```

## LICENSE

This project is licensed under the Apache License 2.0.
See the [LICENSE](LICENSE) file for details.
