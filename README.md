# DDEV Kanopi Drupal Add-on

[![tests](https://github.com/kanopi/ddev-kanopi-drupal/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/kanopi/ddev-kanopi-drupal/actions/workflows/test.yml?query=branch%3Amain)
[![last commit](https://img.shields.io/github/last-commit/kanopi/ddev-kanopi-drupal)](https://github.com/kanopi/ddev-kanopi-drupal/commits)
[![release](https://img.shields.io/github/v/release/kanopi/ddev-kanopi-drupal)](https://github.com/kanopi/ddev-kanopi-drupal/releases/latest)
![project is maintained](https://img.shields.io/maintenance/yes/2026.svg)
[![Documentation](https://img.shields.io/badge/docs-mkdocs-blue.svg)](https://kanopi.github.io/ddev-kanopi-drupal/)

A comprehensive DDEV add-on that provides Kanopi's battle-tested workflow for Drupal development. This add-on includes complete tooling for modern Drupal development with multi-provider hosting support.

---

## ✨ Features

- **30+ Custom Commands** - Complete Drupal development workflow
- **Multi-Provider Hosting** - Pantheon and Acquia support
- **Smart Database Refresh** - 12-hour backup age detection
- **Recipe Development** - Drupal 11 recipe creation and management
- **Theme Development** - Node.js/NPM integration with build tools
- **E2E Testing** - Cypress and Playwright integration with user management
- **Performance Tools** - Critical CSS generation and optimization
- **Service Integration** - Redis/Memcached and Solr support

---

## 📚 Documentation

**[📖 Complete Documentation](https://kanopi.github.io/ddev-kanopi-drupal/)**

### Quick Links

| Topic | Description |
|-------|-------------|
| **[🏁 Getting Started](https://kanopi.github.io/ddev-kanopi-drupal/)** | Installation and setup guide |
| **[⚙️ Custom Configuration](https://kanopi.github.io/ddev-kanopi-drupal/custom-configuration/)** | Common customization examples |
| **[🛠 Commands](https://kanopi.github.io/ddev-kanopi-drupal/commands/)** | Complete command reference |
| **[🔧 Troubleshooting](https://kanopi.github.io/ddev-kanopi-drupal/troubleshooting/)** | Common issues and solutions |

---

## 🏛️ Hosting Providers

### Pantheon Integration
- **Nginx Configuration**: Automatic proxy setup for missing assets
- **Terminus Integration**: Full Pantheon API access with machine token
- **Smart Backups**: 12-hour backup age detection with automatic refresh
- **Redis Caching**: Optimized object caching for Pantheon environments

### Acquia Integration
- **Apache-FPM Configuration**: Native Apache setup matching Acquia Cloud
- **Acquia CLI Integration**: Full Acquia Cloud API access
- **File Proxy**: Apache .htaccess-based proxy for missing files
- **Memcached Caching**: Optimized caching for Acquia environments

---

## 📋 Requirements

- DDEV v1.22.0 or higher
- **Existing DDEV project** - Must be configured before installing this add-on
- Drupal 8+ project
- Hosting provider account (Pantheon or Acquia) with appropriate credentials
- Node.js (managed by add-on via NVM)

---

## 🔧 Management

### Update
```bash
ddev add-on get kanopi/ddev-kanopi-drupal
```

### Remove
```bash
ddev add-on remove kanopi-drupal
```

---

## 🔑 SSH Key Configuration

`REMOTE_SSH_KEY` is optional. If it is not set, the refresh scripts connect with whatever keys your SSH agent forwards (`ddev auth ssh`). Set it only when the host needs one specific key, in `.ddev/config.local.yaml`:

```yaml
web_environment:
  - REMOTE_SSH_KEY=id_ed25519
```

Then load your keys with:

```bash
ddev project-auth
```

When `REMOTE_SSH_KEY` is set, `ddev project-auth` looks for the key on your machine. A bare name like `id_ed25519` is looked up in `~/.ssh/`; you can also give a full or `~/` path. If the file is found, it is copied into the web container and the refresh scripts use only that key (`-i <key> -o IdentitiesOnly=yes`). If no file is found, it forwards your agent with `ddev auth ssh`, and the refresh scripts use the agent key whose **comment** contains `REMOTE_SSH_KEY`.

The older `HOSTING_KEY` name is still read when `REMOTE_SSH_KEY` is not set.

`ddev project-init` runs `ddev project-auth` for you. Re-run it after `ddev restart`, since the copied key does not survive a container rebuild.

To check a key's comment:

```bash
ssh-add -L | grep id_ed25519
```

---

## 🤝 Contributing

This add-on is maintained by [Kanopi Studios](https://kanopi.com). For issues, feature requests, or contributions, please visit our [GitHub repository](https://github.com/kanopi/ddev-kanopi-drupal).

---

## 📄 License

This project is licensed under the GNU General Public License v2 - see the [LICENSE](LICENSE) file for details.
