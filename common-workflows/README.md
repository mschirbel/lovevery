# common-workflows

## TL;DR

Reusable GitHub Actions.
Use them from other repos via:

```yaml
uses: your-org/common-workflows/.github/workflows/<file>.yml@v1
```

---

## Versioning & Releases

We follow **semver**: `vMAJOR.MINOR.PATCH` (e.g., `v1.2.3`).
Consumers should pin to **major**: `@v1`.

### Cut a new release (from `main`)

```bash
# 1) Choose the version
VERSION=v1.2.0

# 2) Tag the commit (annotated tag)
git fetch origin
git checkout main
git pull
git tag -a "$VERSION" -m "Release $VERSION"

# 3) Push the version tag
git push origin "$VERSION"

# 4) (Optional but recommended) Move the rolling major tag (v1 → latest v1.x)
#    This lets users keep using @v1 without changing their workflows.
git tag -fa v1 -m "Update v1 to $VERSION"
git push origin v1 --force
```

### Create the GitHub Release

* Go to **Releases → Draft a new release**
* **Tag**: pick the tag you just pushed (`v1.2.0`)
* **Title**: `v1.2.0`
* **Generate release notes** (or paste changelog)
* **Publish**

> Consumers continue using `uses: your-org/common-workflows/...@v1`.
> Advanced users can pin exact versions, e.g. `@v1.2.0`.
