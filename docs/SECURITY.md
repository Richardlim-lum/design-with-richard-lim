# Security — Design With Richard Lim

## Secret Handling
- `SUPABASE_SERVICE_ROLE_KEY` used only in Next.js server actions and API routes — never in client bundles.
- `NEXT_PUBLIC_SUPABASE_ANON_KEY` is public; safe because RLS governs what it can read/write.
- File storage bucket for PDFs: private bucket; signed URLs generated server-side and returned only after lead row is inserted.

## Permission Model
| Phase | Reads | Writes |
|---|---|---|
| v1 demo (pre-auth) | Public: all published rows. Admin: all rows via service key. | Open for demo (permissive RLS) |
| Post lock-down | Same public reads. Admin: auth.uid() = user_id only. | Owner-scoped RLS; anonymous writes blocked except leads insert |

## Approved-Tools Rule
Only named, scoped tools are callable by any agent action. No tool may call a raw SQL executor, expose the service role key, or perform bulk deletes without an explicit human confirmation step in the UI.

## Audit Principle
Every meaningful write (create, update status, delete, lead created, file downloaded) writes a row to `audit_logs` with `entity_type`, `entity_id`, `action` and `risk_level`. Logs are append-only; no UI delete action exists for audit_logs. At lock-down, audit_logs read policy restricts to authenticated admin session only.

## Lock-Down Checklist (Sprint 4)
- [ ] Replace all v1 permissive write policies with owner-scoped policies
- [ ] Leads insert remains open to anonymous (needed for forms); read restricted to admin
- [ ] /admin route checks session server-side; redirects to /login if absent
- [ ] Service role key confirmed absent from any client-side bundle (verified via `grep`)
- [ ] Storage bucket switched from public to private; signed URLs only
