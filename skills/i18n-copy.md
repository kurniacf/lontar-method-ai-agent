# Skill — Indonesian Copy Conventions

The original showcase project was Indonesian-first. Getting copy right is a product concern, not a translation afterthought.

## Rules

1. **Member + public pages → Indonesian.** Admin pages **English**.
2. **Route slugs follow the audience.** Member uses `/pelatihan`, `/kelas`, `/profil`; admin uses `/admin/users`, `/admin/training`.
3. **Pricing placeholder — pre-launch.** Always render **a pre-launch placeholder** (never "TBA" / "Coming Soon" / "0"). See `rules/pre-launch.md`.
4. **Landing-page stat placeholder — "Segera"** (never numeric placeholders like `0+` or `—`).
5. **Empty states** — Indonesian on member, English on admin:
   - Member: "Belum ada data"
   - Admin: "No data yet"
6. **Error messages** — friendly Indonesian on member, neutral English on admin:
   - Member: "Terjadi kesalahan. Silakan coba lagi."
   - Admin: "Something went wrong. Please retry."
7. **Code identifiers + comments → English always.** No Indonesian variable names. Don't transliterate.

## Translation file structure

`src/core/i18n/locales/id.ts` and `en.ts` share the same nested structure:

```ts
export default {
  common: { save: 'Simpan', cancel: 'Batal', delete: 'Hapus', edit: 'Edit', view: 'Lihat', search: 'Cari', loading: 'Memuat...' },
  brand: { appName: 'the original showcase project', companyName: '{{ORGANIZATION_NAME}}', tagline: '…', copyright: '…' },
  nav: { home: 'Beranda', training: 'Pelatihan', dashboard: 'Dasbor', login: 'Masuk', logout: 'Keluar' },
  auth: { loginTitle: 'Masuk ke Akun Anda', registerTitle: 'Buat Akun Baru', … },
  validation: { required: 'Wajib diisi', email: 'Format email tidak valid', … },
};
```

Access with `useTranslations()`:

```ts
const { t } = useTranslations();
<Button>{t('common.save')}</Button>
```

## Common phrasings

| English | Indonesian |
|---------|-----------|
| Save | Simpan |
| Cancel | Batal |
| Delete | Hapus |
| Edit | Edit (kept) |
| Back | Kembali |
| Next | Selanjutnya |
| Previous | Sebelumnya |
| Submit | Kirim |
| Confirm | Konfirmasi |
| Success | Berhasil |
| Failed | Gagal |
| Welcome | Selamat datang |
| My Classes | Kelas Saya |
| My Certificates | Sertifikat Saya |
| Coming soon | Segera Hadir |
| Coming soon (stat) | Segera |
| Price TBA | (pre-launch placeholder) |

## Tone

- Member UI: **warm + respectful.** Use "Anda" (you — formal). Avoid "kamu" (informal) unless targeting a younger demographic (not us).
- Error messages: **don't blame the user.** "Terjadi kesalahan saat menyimpan. Silakan coba lagi." not "Anda mengirim data yang salah."
- Confirmations: **action-oriented.** "Hapus User?" not "Apakah Anda yakin?"

## Formatting

- Rupiah: `Rp1.000.000` (no space, thousands-separator is dot). Use `formatRupiah()`.
- Date: `21 April 2026` or `21/04/2026`. Use `formatTanggal()` / `formatTanggalSingkat()`.
- Time: 24-hour, `14:30 WIB`.
- Numbers: dot for thousands, comma for decimal.

## When to add an English-only string

Admin-only modals, debug info, developer-facing logs. If it's in member UI, always add both locales.

## Related

- `rag/chunks/frontend/theme-sync.md` — translation key groups
- `rag/chunks/overview/branding.md`
