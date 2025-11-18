# Branching and Release Workflow

1. Create feature branches from `dev` using `feature/<topic>` naming.
2. Commit changes with conventional messages (e.g., `feat: add bootstrap script`).
3. Push the branch and open a pull request targeting `dev`.
4. After review, merge via squash or rebase to keep history linear.
5. Raise a release pull request from `dev` to `main` for production deployments.
6. Tag releases using `v<major>.<minor>.<patch>`.

## Pull Request Checklist
- [ ] Lint/tests pass locally
- [ ] Documentation updated (`docs/task-log.md`)
- [ ] CI workflow succeeds
- [ ] Reviewers assigned and checklist completed

