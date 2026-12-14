# DevOps Shell Scripts

This repository contains shell scripts for setting up DevOps tools and services.

## Promtail setup

The `setup-promtail.sh` script installs Promtail, creates its configuration and systemd service, and starts the service.

### Requirements

- Linux
- Root or `sudo` access
- `curl`
- `unzip`
- `systemd`

### Run the script

Download and run the script directly:

```sh
wget -O setup-promtail.sh https://raw.githubusercontent.com/deepak1024001/devops-sh/main/setup-promtail.sh
chmod +x setup-promtail.sh
sudo ./setup-promtail.sh
```

Or download and run it with Bash in one step:

```sh
wget -qO- https://raw.githubusercontent.com/deepak1024001/devops-sh/main/setup-promtail.sh | sudo bash
```

```sh
wget -qO- https://raw.githubusercontent.com/deepak1024001/devops-sh/main/fix-node-exporter.sh | sudo bash
```

From the repository directory:

```sh
chmod +x setup-promtail.sh
sudo ./setup-promtail.sh
```

Or run it directly with Bash:

```sh
sudo bash setup-promtail.sh
```

### Check the Promtail status

```sh
sudo systemctl status promtail.service
```

To view recent logs:

```sh
sudo journalctl -u promtail.service -n 20
```