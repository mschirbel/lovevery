# app-base Helm Chart

## TL;DR

* Ships: **Deployment**, **Service**, **Ingress**, **ConfigMap**, **ServiceAccount (IRSA)**, **SecretStore (AWS)**, **ExternalSecret**.
* App config (non-secret) comes from **ConfigMap**; secrets are synced from **AWS Secrets Manager** via **External Secrets Operator**.
* Install from ECR (OCI) and override the image via pipeline or `--set image.*`.

---

## What’s inside

* **Deployment** (`templates/deployment.yaml`)
  Runs your container, loads envs from:

  * `ConfigMap` (`config.env` values) via `envFrom.configMapRef`
  * `Secret` produced by `ExternalSecret` via `envFrom.secretRef`

* **Service** (`templates/service.yaml`)
  ClusterIP service mapping port `service.port` → container `service.targetPort`.

* **Ingress** (optional, `templates/ingress.yaml`)
  Disabled by default; enable with `ingress.enabled=true`. Supports class, annotations, hosts, TLS.

* **ConfigMap** (`templates/configmap.yaml`)
  Non-secret environment variables (`.Values.config.env`).

* **ServiceAccount** (`templates/serviceaccount.yaml`)
  Supports IRSA via annotations (e.g., `eks.amazonaws.com/role-arn`).

* **SecretStore (AWS)** (`templates/secretstore.yaml`)
  Config for External Secrets Operator to read from **AWS Secrets Manager** (uses the chart’s ServiceAccount JWT).

* **ExternalSecret** (`templates/externalsecret.yaml`)
  Creates a Kubernetes `Secret` from Secrets Manager keys you list in `.Values.externalSecret.data`.

---

## Prerequisites

* Kubernetes ≥ 1.24
* **External Secrets Operator** installed and running
* Optional (recommended on EKS): **IRSA** role annotated on the ServiceAccount for read access to Secrets Manager
* An image pushed to your ECR (or any registry)

---

## Install / Upgrade

From an OCI ECR repo (example URI; change to your registry/region):

```bash
helm upgrade --install myapp oci://123456789012.dkr.ecr.us-east-1.amazonaws.com/base-chart \
  --version 1.0.0 \
  --namespace apps --create-namespace \
  -f helm/values.dev.yaml \
  --set image.repository=123456789012.dkr.ecr.us-east-1.amazonaws.com/hello-api \
  --set image.tag=abcdef1234
```

> In CI, the pipeline typically sets `image.repository` and `image.tag` to the just-built image; everything else lives in your `helm/values.<env>.yaml`.

---

## Minimal `values.yaml` (defaults)

```yaml
image:
  repository: "000000000000.dkr.ecr.us-east-1.amazonaws.com/your-app"
  tag: "latest"
  pullPolicy: IfNotPresent

replicaCount: 1

service:
  type: ClusterIP
  port: 80
  targetPort: 3000

ingress:
  enabled: false
  className: ""
  annotations: {}
  hosts:
    - host: example.com
      paths:
        - path: /
          pathType: Prefix
  tls: []

config:
  env: {}  # e.g., FOO: "bar"

serviceAccount:
  create: true
  name: ""
  annotations: {}  # e.g., eks.amazonaws.com/role-arn: arn:aws:iam::<acct>:role/<irsa-role>

aws:
  region: us-east-1

externalSecret:
  enabled: true
  refreshInterval: 1h
  secretName: ""  # defaults to <release>-app-base-secrets
  data: []        # map Secrets Manager -> K8s secret keys
  # Example:
  # data:
  #   - secretKey: DATABASE_URL
  #     remoteRef:
  #       key: prod/myapp/db
  #       property: url
```

---

## Common tasks

**Add non-secret env vars**

```yaml
config:
  env:
    RACK_ENV: "production"
    LOG_LEVEL: "info"
```

**Wire a secret from AWS Secrets Manager**

```yaml
externalSecret:
  data:
    - secretKey: DATABASE_URL
      remoteRef:
        key: prod/myapp/db
        property: url
```

**Enable Ingress**

```yaml
ingress:
  enabled: true
  className: "alb"              # or nginx/traefik/etc.
  annotations:
    alb.ingress.kubernetes.io/scheme: internet-facing
  hosts:
    - host: api.example.com
      paths:
        - path: /
          pathType: Prefix
  tls:
    - secretName: tls-api
      hosts: [api.example.com]
```

**Use IRSA**

```yaml
serviceAccount:
  annotations:
    eks.amazonaws.com/role-arn: arn:aws:iam::123456789012:role/myapp-secrets-reader
```

---

## Troubleshooting

* **`ExternalSecret` not syncing**
  Ensure:

  * External Secrets Operator is installed and healthy
  * ServiceAccount has IAM permissions to `secretsmanager:GetSecretValue`
  * `aws.region` matches where your secrets live
  * The `remoteRef.key` and `property` are correct

* **Pod can’t read envs**
  Check the generated Secret/ConfigMap names:

  * ConfigMap: `<release>-app-base-config`
  * Secret: `<release>-app-base-secrets` (unless overridden)

* **Ingress not reachable**
  Confirm ingress class/annotations, DNS record, and that the `Service` port matches `ingress` backend.

---

## Versioning & Publishing

* Chart version is managed in `Chart.yaml` (`version`, `appVersion`).
* Use the provided **“Helm Package & Push to ECR (Reusable)”** workflow to publish:

  * Target: `oci://…/base-chart`
  * Then deploy with the **Helm Deploy** reusable workflow from your app repos.

---

Happy shipping! 🚀
