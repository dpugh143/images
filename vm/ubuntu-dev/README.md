# 🐳 Cloud Native DevHost

A reusable Ubuntu-based development image preloaded with tools to develop, test, observe, and deploy cloud-native resources.

## 📦 Tools Included

- Kubernetes: `kubectl`, `kind`, `k3d`, `helm`, `kustomize`
- AWS: `awscli`, `eksctl`
- IaC: `terraform`
- Observability: `tilt`, `skaffold`
- CLI UX: `jq`, `yq`, `fzf`, `htop`, `tmux`, `bash-completion`
- Languages: `Go`, `Python3`, `bash`

## 🚀 Usage

```bash
make build     # Build image
make run       # Run container with local mount + AWS credentials
