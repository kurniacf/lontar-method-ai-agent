---
source: KNOWLEDGE-BACKEND.md
sections: "§ Certificate subsystem"
last_synced: YYYY-MM-DD
tokens_estimate: 900
related: [entities, usecases, handlers-routes, minio]
---

# Certificate / Credential Subsystem

> **Example chunk.** Applicable if your product issues verifiable certificates. Otherwise delete this chunk.

## Types (example distinction)

| Type | When | Signatures |
|------|------|------------|
| `completion` | Self-paced / async completion (100% progress) | Single signatory (issuer) |
| `competency` | Instructor-led / proctored completion | Dual signatories (trainer + assessor) |

## Entity fields (summary)

Full entity in `backend/entities.example.md` §5.24. Key fields:

- `Code` — unique, format e.g. `CERT{YY}{SEQ}`.
- `Status` — `issued` / `revoked`.
- `PDFPath` — relative object-store path, e.g. `certificates/{year}/{code}.pdf`.
- `QRCodeURL` — verification URL embedded in the PDF.
- `VerificationURL` — full URL `https://app.example.com/verify/{code}`.
- Snapshot fields — denormalised program/user/class info so the PDF re-renders cleanly after source edits.

## PDF generation

- Library: `{{gofpdf / pdfkit / chromium-render}}`.
- QR: `{{skip2/go-qrcode}}`.
- Template: portrait A4, brand logo, signature block, border ornament.
- Output streamed to object storage; `PDFPath` persisted.

## Routes

### Public (no auth)

- `GET /api/certificates/verify/:code` — returns `issued` / `revoked` / `not_found` with snapshot fields.

### Member (auth)

- `GET /api/certificates` — paginated, own certs only.
- `GET /api/certificates/:id` — ownership verified.
- `GET /api/certificates/:id/download` — streams PDF.

### Admin (permission-guarded)

| Method | Path | Permission |
|--------|------|------------|
| GET | `/admin/certificates` | certificates.view |
| GET | `/admin/certificates/stats` | certificates.view |
| GET | `/admin/certificates/:id` | certificates.view |
| POST | `/admin/certificates/generate` | certificates.generate |
| POST | `/admin/certificates/generate/bulk` | certificates.generate |
| PUT | `/admin/certificates/:id/revoke` | certificates.revoke |
| GET | `/admin/certificates/eligible/:{{parentResourceId}}` | certificates.view |

## Generation rules

1. Validate enrollment exists + completion criteria met (status or progress %).
2. Choose type (completion vs competency).
3. Pull signer metadata (from training defaults + class assessor).
4. Render PDF, embed QR, upload to MinIO.
5. Persist `Certificate` row.
6. Emit audit log via `AuditLogger`.

## Bulk generation

`POST /admin/certificates/generate/bulk` accepts `{{enrollment_ids[]}}` OR `{{parent_id}}`. Returns per-row success/failure report. Not transactionalised — partial success is acceptable.

## Revocation

`PUT /admin/certificates/:id/revoke` with `{ reason }`: sets status + revoked fields. Does NOT delete the PDF — verify endpoint reports `revoked` with reason.

## Regeneration

`POST /admin/certificates/:id/regenerate-pdf` (useful after a template change). Keeps the `Code`.

## Related

- `backend/minio.md` — storage path + policy
- `backend/entities.md` — entity shape
