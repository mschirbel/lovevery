# Interview Monorepo

This repo is a demo for concept-showing only, not production-ready. It skips hardening and real ops needs like:
1. proper secrets & IAM least-privilege
2. security scans/signing/policies
3. health probes, scaling, resources, rollbacks
4. observability (logs/metrics/traces) and alerts

## TL;DR (one-liners)

* **`rails-app`** — Minimal Rails API (“Hello World”) with multi-stage Dockerfile.
* **`base-helm-chart`** — Reusable Helm chart (Deployment, Service, Ingress, ConfigMap, ExternalSecrets for AWS).
* **`common-workflows`** — Reusable GitHub Actions: ECR build/push, Helm deploy, Helm package/push, TF lint/security.
* **`terraform-aws-vpc`** — Thin wrapper around community VPC module with org naming/tags.
* **`terraform-aws-eks`** — Thin wrapper around community EKS module (IRSA, addons, node groups).
* **`terraform-aws-rds`** — Thin wrapper around community RDS module (sane defaults, Secrets Manager).
* **`live-infrastructure`** — Minimal Terragrunt configuration for Multi-Account deployment.

---

## Repository layout

```
.
├─ rails-app/
│  └─ app/                       # Rails “Hello World” + multi-stage Dockerfile
│  └─ .github/workflows/         # App CI/CD calling common-workflows
├─ helm-chart/
│  └─ base-helm-chart/           # Base Helm chart (OCI-published)
├─ common-workflows/
│  └─ .github/workflows/
│     ├─ ecr-build-push.yml      # Build Docker & push to ECR (reusable)
│     ├─ helm-deploy.yml         # Deploy OCI chart with env values (reusable)
│     ├─ helm-package-push.yml   # Package chart & push to ECR (reusable)
│     └─ tf-static-analysis.yml  # TFLint + tfsec (reusable)
└─ terraform-aws-eks/
└─ terraform-aws-rds/
└─ terraform-aws-vpc/
└─ live-infrastructure/


```

---

## How pieces fit...

1. **Build**: `rails-app` → reusable **ECR Build & Push** workflow → image in ECR.
2. **Deploy**: app repo workflow calls **Helm Deploy**, which pulls **base-helm-chart** (published to ECR as OCI) and applies `helm/values.<env>.yaml`.
3. **Infra**: consumers can use **terraform/** modules to create VPC/EKS/RDS using Terragrunt.
4. **Quality**: Terraform modules call **tf-static-analysis** for TFLint/tfsec.

---

## Folder details

### `rails-app`

* Rails API that always returns **“Hello World”**.
* **Multi-stage Dockerfile** with build args for environment knobs; secrets are runtime envs (e.g., `SECRET_KEY_BASE`).
* App CI/CD shows:

  * Build & push to ECR (dev) → Deploy to dev → manual approval → Build & Deploy to prod.

### `base-helm-chart`

* Base chart with **Deployment**, **Service**, **Ingress**, **ConfigMap**, **ServiceAccount (IRSA)**, **SecretStore (AWS)**, and **ExternalSecret**.
* Non-secret envs via ConfigMap; secrets via External Secrets Operator from AWS Secrets Manager.
* Published as **OCI chart** in ECR using the **helm-package-push** workflow.

### `common-workflows/.github/workflows`

Reusable GitHub Actions:

* `build-docker-image.yml` — build Docker and push to ECR (tags: `${GITHUB_SHA}`, and `latest` on main/master).
* `deploy-helm-chart.yml` — deploy OCI chart with `helm/values.<env>.yaml`; supports image overrides.
* `package-helm-chart.yml` — package/push Helm chart to ECR (OCI).
* `terraform-module-scan.yml` — run **TFLint** + **tfsec** with SARIF upload.

Use them via:

```yaml
uses: your-org/your-mono-repo/common-workflows/.github/workflows/<file>.yml@v1
```

### `terraform-aws-vpc`

* Wrapper around `terraform-aws-modules/vpc/aws` with “lovevery” naming/tags.
* Exposes core VPC inputs (CIDR, subnets, NAT config) and outputs `vpc_id`.

### `terraform-aws-eks`

* Wrapper around `terraform-aws-modules/eks/aws` (`~> 20`), **IRSA** enabled, addons (VPC CNI/CoreDNS/Kube-proxy), managed node groups (incl. Bottlerocket), access entries.
* Outputs cluster details and OIDC provider ARN.

### `terraform-aws-rds`

* Wrapper around `terraform-aws-modules/rds/aws` with secure defaults (encryption, backups, optional Multi-AZ, Secrets Manager for master password).
* Outputs endpoints, port, and (if managed) master user secret ARN.