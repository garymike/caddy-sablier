# caddy-sablier

[Caddy](https://caddyserver.com) with the [Sablier](https://github.com/sablierapp/sablier) plugin, built from the official Caddy images.

```
docker pull ghcr.io/garymike/caddy-sablier:<caddy version>-sablier<plugin version>
```

Images are published from `main` by [build.yml](.github/workflows/build.yml) with an SBOM and a signed build attestation:

```
gh attestation verify oci://ghcr.io/garymike/caddy-sablier@<digest> --repo garymike/caddy-sablier
```
