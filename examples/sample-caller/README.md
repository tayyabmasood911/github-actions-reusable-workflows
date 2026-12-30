# Sample Caller Project

Minimal example showing how a consumer repository invokes the reusable workflows in this repo.

## Included Files
- `.github/workflows/ci.yml` — calls `lint.yml`, `test.yml`, and `docker.yml` via `workflow_call`
- `app.py` / `test_app.py` — simple Python module and pytest test
- `Dockerfile` — non-root container image built by `docker.yml`

To reuse `terraform.yml`, add a job pointing at `tayyabmasood911/github-actions-reusable-workflows/.github/workflows/terraform.yml@main` with `working-directory` set to your Terraform directory.
