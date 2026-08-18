# jfrog-demo-security

Source for the JFrog Runtime demo image `jfrog-demo-security:latest`.

Reconstructed from the running image (Alpine 3.15.4 + app/config copies).
Reference digest (Artifactory): `sha256:d239789fd1ca208ca09ed2e26a0b6d14bd519b838360cd22e7c60799b43c44af`

## Build

```bash
docker build -t jfrog-demo-security:latest .
```

## Manifest

See `oci/manifest.json` (Docker schema 2) and `oci/config.json`.

## Note

This image is an intentional security-demo artifact (known-vulnerable deps).
Do not use in production.
