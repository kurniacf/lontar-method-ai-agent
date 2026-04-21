# Placeholders

When reusing this template for a new project, replace the following
placeholder tokens across the `ai-agent/` folder (a simple `rg` + `sed`
pass is sufficient).

| Placeholder              | Meaning                                   | Example value            |
|--------------------------|-------------------------------------------|--------------------------|
| `{{ORGANIZATION_NAME}}`  | Your organization or company name         | `Acme Corp`              |
| `{{ORG_SLUG}}`           | URL-safe short form (logo filenames)      | `acme`                   |
| `{{PROJECT_NAME}}`       | Your product / platform name              | `Acme LMS`               |
| `{{PROJECT_ROOT}}`       | Absolute path to your project on disk     | `/home/you/projects/foo` |
| `{{BACKEND_DIR}}`        | Backend subfolder name                    | `api` / `<backend-folder>`    |
| `{{FRONTEND_DIR}}`       | Frontend subfolder name                   | `web` / `<frontend-folder>`    |
| `{{MINIO_BUCKET}}`       | Your MinIO / S3 bucket name               | `acme-bucket`            |
| `{{HOME}}`               | Your OS home directory                    | `/home/you`              |
| `{{GO_VERSION}}`         | Go runtime version                        | `1.24.3`                 |
| `{{NODE_VERSION}}`       | Node runtime version                      | `20.x`                   |
| `{{YOUR_MODULE_NAME}}`   | Go module path                            | `github.com/you/acme`    |
| `app.example.com`        | Your production app domain                | `app.acme.com`           |
| `api.example.com`        | Your production API domain                | `api.acme.com`           |
| `@example.com`           | Your org's email domain (for seed users)  | `@acme.com`              |
| `{{DomainEntity1}}`      | Your flagship entity (PascalCase)         | `Invoice`                |
| `{{DomainUseCase}}`      | Use-case matching the above               | `InvoiceUseCase`         |
| `{{domain}}`             | Flagship entity (camelCase, filenames)    | `invoice`                |
| `{{perm_module}}`        | Permission module name (snake_case)       | `invoices`               |
| `{{TABLE_NAME_PLURAL}}`  | SQL table name                            | `invoices`               |
| `{{entity_name_snake}}`  | Same entity, snake_case                   | `invoice`                |
| `{{gateway}}`            | Your payment gateway slug                 | `stripe` / `xendit` / `midtrans` |
| `{{GATEWAY}}`            | Uppercase env-var prefix for gateway      | `STRIPE` / `MIDTRANS`    |
| `{{provider}}`           | Gateway implementation file stem          | `stripe`                 |
| `{{Gateway}}`            | Gateway in handler method names           | `Stripe` / `Midtrans`    |
| `{{CITY, COUNTRY}}`      | Your org's location                       | `San Francisco, USA`     |
| `{{TIMEZONE}}`           | Operating timezone                        | `PST` / `WIB`            |
| `YYYY-MM-DD`             | Date of last chunk sync                   | `2026-04-21`             |

## How to apply

One-liner per placeholder (adjust for your shell):

```bash
# Linux / macOS / Git Bash
rg -l '{{ORGANIZATION_NAME}}' ai-agent/ | xargs sed -i 's/{{ORGANIZATION_NAME}}/Acme Corp/g'

# PowerShell
Get-ChildItem ai-agent/ -Recurse -File | ForEach-Object {
  (Get-Content $_ -Raw) -replace '\{\{ORGANIZATION_NAME\}\}','Acme Corp' | Set-Content $_
}
```

Repeat for every placeholder you use.

## Partial-replacement strategy

If you adopt only part of this template (say, just the agents + rules, not
the chunks), replace only the placeholders in the files you keep. Orphan
placeholders in unused files do no harm, but they signal drift.

## Regenerating after placeholder swap

After you replace placeholders:

1. Invoke `knowledge-writer` to produce real chunks from your
   `KNOWLEDGE*.md` files.
2. Open each `*.example.md` and confirm it still reads correctly — the
   generic template text + your specific placeholders should now describe
   your project accurately.

## What NOT to replace

- `@anthropic.com` — preserved for `Co-Authored-By` commit trailers.
- `kurniacf.com` — the Author's site, preserved as an attribution pointer.
- `example.com` leftovers inside real email addresses in code samples — these
  are fine as generic test data; change only if your project uses a different
  placeholder convention.
- ISO / BNSP / SKKNI references in the example chunks — leave them as
  illustrations even if your project has nothing to do with ISO standards;
  they show readers what *domain-specific* content looks like in a chunk.
