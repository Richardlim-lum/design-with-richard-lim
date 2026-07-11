# Tasks — Design With Richard Lim

## Gantt Overview
```
Sprint 1 [DB + Public Pages]      ████░░░░░░░░
Sprint 2 [Admin CRUD Engine]      ░░░░████░░░░
Sprint 3 [Lead Capture] ← v1 ✓   ░░░░░░░░████  ← v1 functional milestone
Sprint 4 [Lock It Down]           ░░░░░░░░░░░░████
Sprint 5 [Testimonials + Events]  ░░░░░░░░░░░░░░░░████
```

---

## Sprint 1 — Database, Seed Data & Public Pages
**Goal:** Anonymous visitor can browse the site and read content — no login required.

- [ ] Apply migration SQL to Supabase project
- [ ] Confirm seed rows visible via Supabase table editor
- [ ] Next.js project scaffolded on Vercel with Tailwind
- [ ] `/` homepage: hero ("Design Your Life & Business Like an Architect"), nav, published testimonials strip
- [ ] `/content` library: grid of published content_items, filtered by type tabs
- [ ] `/content/[slug]` detail page: title, body, category badge, download CTA if resource
- [ ] `/programmes` page: list published programmes with event_date and price_display
- [ ] All five UI states on every page: loading skeleton, empty ("No content yet"), partial, error banner, ready
- [ ] No broken links; all nav items resolve

**Definition of Done:** Deploy preview URL shows homepage with seeded content and programmes; /content/[slug] renders article body from DB; no console errors.

---

## Sprint 2 — Core Publishing Engine (Admin CRUD)
**Goal:** Richard can create, edit, publish and delete content from /admin — every action persists to DB.

- [ ] `/admin` route (no auth guard yet — obscure path, demo only)
- [ ] Admin content list: table of all content_items with status badge, edit/delete actions
- [ ] Create content form: title, slug (auto-generated from title), content_type select, category select, excerpt, body (Tiptap rich text), cover_image_url, file_url, unlock_email_required toggle
- [ ] Edit form pre-populates all fields from DB row
- [ ] Publish / unpublish toggle: updates `status` and sets `published_at`; public page reflects within one reload
- [ ] Delete with confirmation dialog: writes audit_log row (`risk_level='critical'`), then deletes
- [ ] Upload PDF to Supabase Storage; file_url stored on content_items row
- [ ] Admin programmes list: create/edit/publish programmes
- [ ] Zero dead buttons — every control either persists data or shows an error

**Definition of Done:** Richard creates a new article at /admin, publishes it, opens /content in a fresh tab and sees the article in the list. Edits title, saves — updated title visible on public page. Deletes a draft — row gone from DB confirmed in Supabase editor.

---

## Sprint 3 — Lead Capture: Enquiry Form & Resource Download Gate ✅ v1 Functional
**Goal:** Visitors can enquire and download resources; Richard sees all leads in admin. Full success scenario works end-to-end.

- [ ] `/contact` page: enquiry form (name, email, message, interest_area dropdown); POST to `/api/leads`
- [ ] On valid submit: lead row inserted, success message shown, form cleared
- [ ] Error state: inline validation + API error banner
- [ ] Resource download gate: email-capture modal on resource content_items where `unlock_email_required=true`
- [ ] Modal submit: inserts lead (source='download', content_item_id), returns signed file URL, browser downloads file
- [ ] `/admin/leads` page: table of all leads sorted by created_at desc, showing name, email, interest_area, source, status
- [ ] Lead status dropdown (new / contacted / converted) updates on change
- [ ] `score_lead` server function: adds rule-based `ai_interest_score` on lead insert
- [ ] Audit log row written for every new lead and every status change

**Definition of Done (v1 milestone):** End-to-end test passes (see TEST_PLAN.md scenario 1). All three rows (article read → download lead → enquiry lead) visible in /admin/leads. No login required for public actions. Site is fully demoable.

---

## Sprint 4 — Lock It Down
**Goal:** /admin is private; only Richard's authenticated session can write; RLS owner policies in place.

- [ ] Supabase Auth: enable email provider; create Richard's admin account
- [ ] `/login` page: email + password form using Supabase Auth
- [ ] `/admin` middleware: redirect to /login if no valid session
- [ ] Replace all v1 permissive write RLS policies with `auth.uid() = user_id` on content_items, programmes, testimonials, audit_logs
- [ ] leads insert remains open to anonymous; leads select restricted to authenticated session
- [ ] Storage bucket: switch to private; all file_url returned as signed URLs (server-side only)
- [ ] Verify: `curl` to Supabase REST API as anonymous returns 0 rows for leads — pass/fail check
- [ ] Confirm service role key not present in client bundle (`grep SUPABASE_SERVICE_ROLE_KEY .next/`)

**Definition of Done:** Unauthenticated browser at /admin redirects to /login. Anonymous Supabase client cannot insert into content_items. Public pages still render published content. Richard logs in and reaches /admin dashboard.

---

## Sprint 5 — Testimonials, Event Registrations & Polish
**Goal:** Testimonials live on public site; visitors can register for events; site on custom domain.

- [ ] `/admin/testimonials`: create/edit/publish/sort testimonials
- [ ] Homepage testimonials section: shows published testimonials ordered by sort_order
- [ ] Programme detail page `/programmes/[slug]`: description, date, CTA button → registration form
- [ ] Registration form: name, email, source='event', programme_id → lead row
- [ ] SEO: `<title>`, `<meta description>`, `og:image` on all public pages using seo_title / seo_description fields
- [ ] Custom domain configured on Vercel; HTTPS confirmed
- [ ] Admin dashboard summary: counts of published articles, leads this week, new leads

**Definition of Done:** Visitor registers for a masterclass; row appears in /admin/leads with source='event' and correct programme_id. Homepage displays at least 1 testimonial. Site resolves at custom domain over HTTPS.
