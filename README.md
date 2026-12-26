# Homebrew Tap for ithildin

Operational blast-radius analysis and guardrails for Terraform, OpenTofu, and Kubernetes PRs — zero daemon, single static Go binary.

## Install

```bash
brew install --cask eruallhigh/tap/ithildin
```

## Upgrade

```bash
brew upgrade --cask ithildin
```

## Automation

`Casks/ithildin.rb` is automatically synced from [`eruallhigh/ithildin`](https://github.com/eruallhigh/ithildin/releases/latest) by [`.github/workflows/sync-cask.yml`](.github/workflows/sync-cask.yml) using this repository's built-in `GITHUB_TOKEN` (no cross-repo PAT required).
