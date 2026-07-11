# PRD — Design With Richard Lim

## Problem
Richard's educational content (articles, frameworks, masterclasses, worksheets) is scattered across rented platforms he does not control. He has no single owned site to publish, organise and capture leads from.

## Target User
**Primary (admin/creator):** Richard Lim — creates and publishes all content.  
**Secondary (audience):** Professionals, executives, founders and retirees seeking to design their life, career, business, wealth or legacy.

## Core Objects
| Object | Purpose |
|---|---|
| `content_items` | Articles, frameworks, resources (PDFs) |
| `programmes` | Masterclasses, workshops, coaching offers |
| `leads` | Enquiries, download gates, event registrations |
| `testimonials` | Published success stories |
| `audit_logs` | Record of every meaningful write action |

## MVP Must-Haves (v1)
- [ ] Public homepage with brand tagline and navigation
- [ ] Public content library (articles, frameworks, resources) rendered from DB
- [ ] Single content detail page
- [ ] Public services/programmes listing page
- [ ] Downloadable resource behind email-capture gate
- [ ] Enquiry/contact form → stored as lead
- [ ] Admin dashboard: list, create, edit, publish/unpublish, delete content items
- [ ] All UI states handled: loading, empty, error, partial, ready
- [ ] Audit log written for every admin write

## Non-Goals (v1)
Payments, email automation, social posting, membership community, AI coaching, mobile app, analytics dashboards, multilingual, live video, CRM integrations.

## Definition of Done
**Success scenario:** A visitor lands on the public site, reads a published article, downloads the Life Architecture Worksheet by entering their email, and submits a coaching enquiry. Richard opens /admin, sees all three data rows, edits an article, publishes it, and the updated text appears on the public page — all without a developer's help.
