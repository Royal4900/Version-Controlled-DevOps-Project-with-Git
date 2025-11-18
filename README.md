# DevOps Task 4 – Version-Controlled Project

This repository shows a lightweight DevOps project that follows Git best practices
requested in Task 4. It contains scripts, infrastructure stubs, automation
examples, and Markdown documentation for tracking work.

## Objectives
- Manage work via `main`, `dev`, and feature branches
- Use pull requests to merge changes after review
- Keep documentation, scripts, and infra definitions versioned
- Provide reproducible bootstrap steps for developers

## Repository Layout
- `scripts/` – helper scripts for bootstrap, testing, and deployment
- `docs/` – Markdown logs for tasks, decisions, and runbooks
- `infra/terraform/` – placeholder Terraform module showcasing infra-as-code
- `.github/workflows/` – sample CI pipeline (lint + tests)
- `environments/` – parameter files per environment (dev, staging, prod)

## Branching Strategy
We follow a simplified GitFlow model:
1. `main` contains production-ready code and is protected.
2. `dev` is the integration branch synced via pull requests.
3. Feature branches use the `feature/<short-description>` naming pattern.

Developers branch from `dev`, open pull requests back into `dev`, and merge to
`main` only through release pull requests.

## Getting Started
1. Clone the repo and install prerequisites (Git, Docker, Terraform).
2. Run `scripts/bootstrap.ps1` (Windows) or `scripts/bootstrap.sh` (Unix) to set
   up local tooling.
3. Update `docs/task-log.md` as you complete subtasks.
4. Implement infrastructure or automation work inside `infra/` and `scripts/`.

## Next Steps
- Wire the sample GitHub Actions workflow to a real project
- Flesh out Terraform modules in `infra/terraform`
- Add environment-specific configuration in `environments/`

