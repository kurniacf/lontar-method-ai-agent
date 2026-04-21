---
source: KNOWLEDGE-BACKEND.md
sections: "§ IoC — MinioService + File uploads"
last_synced: YYYY-MM-DD
tokens_estimate: 600
related: [env-vars, certificates]
---

# Object Storage (MinIO / S3-compatible)

> **Example chunk.** Populate with your bucket + path conventions.

Service: `internal/gateway/media/minio_service.go`.

## Config

- Bucket: **`{{MINIO_BUCKET}}`** — auto-created + public-read policy on startup via a `minio-init` service in `docker-compose.yml`.
- Endpoint: `localhost:9020` (Docker maps 9020→9000). Console at `:9021`.
- Credentials: `MINIO_ACCESS_KEY` / `MINIO_SECRET_KEY`.
- Public URL override: `MINIO_PUBLIC_URL` (for CDN fronting).

## Path conventions

All paths stored **relative** in DB; resolved via `media.ResolveStorageURL()` in responses.

| Prefix | Content |
|--------|---------|
| `avatars/{userCode}/avatar_{uuid}_{ts}.jpg` | Profile avatars (2 MB max, jpg/jpeg/png/webp) |
| `users/...` | User-scoped misc |
| `thumbnails/...` | Thumbnails |
| `materials/videos/...` | Video uploads (100 MB max) |
| `materials/documents/...` | Document uploads (20 MB max) |
| `materials/images/...` | Editor inline images (10 MB max) |
| `attachments/...` | Generic attachments |
| `submissions/...` | User submissions |
| `payments/{orderCode}/proof_{ts}.{ext}` | Payment proof (5 MB max) |
| `exports/{userCode}/{filename}.xlsx` | Admin data exports |
| `certificates/{year}/{code}.pdf` | Generated certificate PDFs |

Public-read policy covers all of the above prefixes.

## Fallback order

1. MinIO (default, `STORAGE_PROVIDER=minio`).
2. Cloudinary (if configured).
3. Local filesystem (dev-only, `STORAGE_PROVIDER=local`).

## Upload API

- `minioService.UploadFile(ctx, file, prefix)` — generic 10 MB image default.
- `minioService.UploadMaterialFile(ctx, file, prefix, maxSize, allowedMIMEs)` — per-type limits.
- Avatar uploads add a magic-bytes sniff to prevent mislabelled file uploads.

## Size limits (summary)

| Asset | Max | MIME whitelist |
|-------|-----|---------------|
| Avatar | 2 MB | image/jpeg, image/png, image/webp |
| Material image | 10 MB | image/* |
| Material document | 20 MB | pdf, doc, docx, xls, xlsx |
| Material video | 100 MB | video/mp4, video/webm, video/quicktime |
| Payment proof | 5 MB | image/*, pdf |

## Related

- `backend/env-vars.md`
- `backend/certificates.md`
