# Architecture — Design With Richard Lim

## Stack
| Layer | Choice |
|---|---|
| Frontend | Next.js 14 (App Router) on Vercel |
| Database + Auth | Supabase (Postgres + RLS + Storage) |
| Rich text | Tiptap (client component) |
| File storage | Supabase Storage (PDFs, images) |
| Styling | Tailwind CSS |

## Now vs Later (Feature Terms)
**Now:** public pages, content CRUD, lead capture, resource download gate, audit log.  
**Next:** admin auth, owner-scoped RLS, testimonials admin, event registrations, SEO meta, custom domain.  
**Later:** scheduled publishing, AI tagging/SEO suggestions, email integration, payment gateway, booking system.

## Key Action — Visitor Downloads a Resource
1. Visitor clicks "Download" on a resource page.
2. Front end shows an email-capture modal.
3. On submit: POST `/api/leads` → inserts row into `leads` (name optional, email required, source='download', content_item_id).
4. API returns the `file_url` from `content_items`.
5. Browser triggers file download; modal closes.
6. Audit log row written: `action='lead_created'`, `entity_type='leads'`, `risk_level='low'`.
7. Admin refreshes /admin/leads and sees the new row.

## Layer Plan
1. **Data first** — tables, constraints, RLS, seed rows.
2. **App logic** — Next.js server actions + API routes for CRUD; public pages server-rendered.
3. **Smart features later** — AI tagging and scoring sit on top; removing them leaves the core intact.

## Core Runs Without AI
Every publish, lead capture, and admin action is pure Postgres + Next.js. AI fields (`ai_tags`, `ai_interest_score`) are nullable; the app never blocks on them.
