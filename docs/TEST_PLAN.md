# Test Plan — Design With Richard Lim

## Scenario 1 — Full v1 End-to-End (manual)

**Step 1 — Read an article**
1. Open public site homepage (no login).
2. Click nav → Content Library.
3. Click "The Five Pillars of a Designed Life".
4. ✅ Article body renders in full; category badge shows "Life Design".

**Step 2 — Download a resource**
1. Navigate to Content Library; click resource tile "Life Architecture Framework — Starter Worksheet".
2. Click "Download Worksheet" button.
3. Email-capture modal appears.
4. Enter `test@example.com`, click "Get My Copy".
5. ✅ Lead row inserted in `leads` (source='download'); file download triggered in browser.
6. ✅ `ai_interest_score` populated on the lead row.

**Step 3 — Submit an enquiry**
1. Navigate to /contact.
2. Fill name, email, message (>50 words), interest_area = "Coaching".
3. Click "Send Message".
4. ✅ Success banner appears; form clears.
5. ✅ New lead row in `leads` (source='enquiry', interest_area='Coaching', ai_interest_score ≥ 40).

**Step 4 — Admin publishes new article**
1. Open /admin (Sprint 2 — no auth guard yet; Sprint 4 — login first).
2. Click "New Content" → fill title "Legacy Planning for Business Owners", content_type=article, body, category=Legacy.
3. Click "Save Draft" → row appears in admin list with status=draft.
4. Click "Publish" toggle.
5. Open /content in new tab.
6. ✅ New article appears in library; /content/legacy-planning-for-business-owners renders correctly.
7. Edit title → save → ✅ updated title on public page.

## Empty / Error Cases
| Case | Expected behaviour |
|---|---|
| /content with no published items | Empty state card: "Content coming soon — check back shortly" |
| Enquiry form submitted with blank email | Inline validation error; no lead row inserted |
| Supabase unreachable on /content/[slug] | Error banner: "Couldn't load this content. Please refresh." |
| Download modal: invalid email format | Inline error; no lead row; no download URL returned |
| Admin deletes a published article | Confirmation dialog shown; on confirm, row deleted and audit_log written; public page returns 404 |
| Lead scoring server function throws | Lead still inserted; ai_interest_score left null; error logged server-side; no user-visible crash |

## Regression Checks (run after each sprint)
- [ ] Public pages render without login
- [ ] No SUPABASE_SERVICE_ROLE_KEY in browser network tab
- [ ] Every form submit results in a DB row (verify in Supabase table editor)
- [ ] Audit log has a row for every admin write action
- [ ] 404 page shown for unknown /content/[slug]
