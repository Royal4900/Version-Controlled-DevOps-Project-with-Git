# Runbook

## Bootstrap
- Run the OS-specific script in `scripts/` with required flags.
- Verify `git`, `terraform`, and `docker` versions using `--version`.

## CI/CD
- GitHub Actions workflow `CI` runs on each PR to `dev` and `main`.
- Add more jobs (lint, terraform plan, docker build) as needed.

## Infrastructure Changes
1. Create a feature branch.
2. Update Terraform files under `infra/terraform`.
3. Run `terraform fmt` and `terraform validate`.
4. Document outputs in `docs/task-log.md`.
5. Open PR with plan results attached.

## Deployment
- Use environment manifests in `environments/` to keep runtime configs.
- During release PR, update `image_tag` before merging to `main`.

