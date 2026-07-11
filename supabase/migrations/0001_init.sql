create table if not exists content_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  title text not null,
  slug text not null unique,
  body text,
  excerpt text,
  content_type text not null default 'article',
  category text,
  status text not null default 'draft',
  cover_image_url text,
  file_url text,
  unlock_email_required boolean not null default false,
  published_at timestamptz,
  seo_title text,
  seo_description text,
  ai_tags text,
  ai_tags_source text,
  ai_tags_confidence numeric,
  ai_tags_review_status text default 'unreviewed'
);

alter table content_items enable row level security;
drop policy if exists "content_items_v1_read" on content_items;
create policy "content_items_v1_read" on content_items for select using (true);
drop policy if exists "content_items_v1_write" on content_items;
create policy "content_items_v1_write" on content_items for all using (true) with check (true);

create table if not exists programmes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  title text not null,
  slug text not null unique,
  description text,
  programme_type text not null default 'masterclass',
  status text not null default 'draft',
  event_date timestamptz,
  cover_image_url text,
  price_display text
);

alter table programmes enable row level security;
drop policy if exists "programmes_v1_read" on programmes;
create policy "programmes_v1_read" on programmes for select using (true);
drop policy if exists "programmes_v1_write" on programmes;
create policy "programmes_v1_write" on programmes for all using (true) with check (true);

create table if not exists leads (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  name text not null,
  email text not null,
  message text,
  interest_area text,
  source text not null default 'enquiry',
  programme_id uuid,
  content_item_id uuid,
  status text not null default 'new',
  ai_interest_score numeric,
  ai_interest_score_source text,
  ai_interest_score_confidence numeric,
  ai_interest_score_review_status text default 'unreviewed'
);

alter table leads enable row level security;
drop policy if exists "leads_v1_read" on leads;
create policy "leads_v1_read" on leads for select using (true);
drop policy if exists "leads_v1_write" on leads;
create policy "leads_v1_write" on leads for all using (true) with check (true);

create table if not exists testimonials (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  author_name text not null,
  author_role text,
  body text not null,
  status text not null default 'draft',
  programme_id uuid,
  sort_order integer not null default 0
);

alter table testimonials enable row level security;
drop policy if exists "testimonials_v1_read" on testimonials;
create policy "testimonials_v1_read" on testimonials for select using (true);
drop policy if exists "testimonials_v1_write" on testimonials;
create policy "testimonials_v1_write" on testimonials for all using (true) with check (true);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  action text not null,
  entity_type text not null,
  entity_id uuid,
  payload jsonb,
  risk_level text not null default 'low'
);

alter table audit_logs enable row level security;
drop policy if exists "audit_logs_v1_read" on audit_logs;
create policy "audit_logs_v1_read" on audit_logs for select using (true);
drop policy if exists "audit_logs_v1_write" on audit_logs;
create policy "audit_logs_v1_write" on audit_logs for all using (true) with check (true);

insert into content_items (title, slug, body, excerpt, content_type, category, status, published_at) values
(
  'The Five Pillars of a Designed Life',
  'five-pillars-designed-life',
  'Most people build their lives reactively — responding to circumstances rather than designing with intention. The Life Architect approach begins with five foundational pillars: Health, Career, Relationships, Wealth and Legacy. Each pillar is not standalone; they are load-bearing walls in a structure that must balance to stand. This framework gives you the blueprint to assess, prioritise and rebuild each area with clarity.',
  'Discover the five load-bearing pillars of a purposefully designed life — and how to balance them.',
  'article',
  'Life Design',
  'published',
  now() - interval '10 days'
),
(
  'Architect Your Career: From Reactive to Intentional',
  'architect-your-career',
  'A career built without a plan is like a building without drawings — it may stand for a while, but it will not endure. This article walks through the three career design phases: Audit, Blueprint and Build. Use the accompanying worksheet to map your current role against your five-year vision.',
  'Move from reacting to job opportunities to deliberately designing a career that serves your life.',
  'article',
  'Career Design',
  'published',
  now() - interval '5 days'
),
(
  'Life Architecture Framework — Starter Worksheet',
  'life-architecture-framework-worksheet',
  'A practical one-page worksheet to assess all five life pillars, identify gaps and set a 90-day design sprint. Download, print and complete in under 30 minutes.',
  'Free downloadable worksheet: assess your life pillars and set your 90-day design sprint.',
  'resource',
  'Frameworks',
  'published',
  now() - interval '3 days'
),
(
  'Design Your Business Like an Architect: The Blueprint Method',
  'design-your-business-blueprint-method',
  'Before any great building rises, an architect draws the plans. This masterclass framework applies the same discipline to business design — vision, structure, systems and legacy. Suitable for founders, executives and career-changers who want to build something that lasts.',
  'Apply architectural thinking to your business: vision, structure, systems and lasting legacy.',
  'framework',
  'Business Design',
  'published',
  now() - interval '1 day'
);

insert into programmes (title, slug, description, programme_type, status, event_date, price_display) values
(
  'Design Your Life Masterclass — Cohort 3',
  'design-your-life-masterclass-cohort-3',
  'A full-day live workshop where you will map your life pillars, identify misalignments and leave with a 12-month Life Blueprint. Limited to 20 participants for deep work.',
  'masterclass',
  'published',
  now() + interval '30 days',
  'By application'
),
(
  'Life Architect 1-to-1 Coaching Programme',
  'life-architect-1to1-coaching',
  'A 12-week private coaching engagement. We work through your health, career, business, wealth and legacy pillars using the Life Architecture framework, producing a personalised blueprint and 90-day sprint plan.',
  'coaching',
  'published',
  null,
  'By enquiry'
),
(
  'Wealth Architecture Workshop',
  'wealth-architecture-workshop',
  'A half-day intensive focused on the Wealth pillar: cash-flow design, investment philosophy and legacy wealth planning for professionals and business owners.',
  'workshop',
  'published',
  now() + interval '60 days',
  'By application'
);

insert into testimonials (author_name, author_role, body, status, sort_order) values
(
  'Mei Ling Tan',
  'Senior Director, Financial Services',
  'Richard''s Life Architecture framework gave me a language and a structure for something I had been feeling but couldn''t articulate. Three months after the masterclass I had a clear blueprint for my next career chapter and had reduced my working hours by 20% without a drop in impact.',
  'published',
  1
),
(
  'James Okafor',
  'Founder & CEO, Logistics Start-up',
  'I came in thinking I needed a business coach. I left with a life plan. The pillar framework exposed a wealth gap I had been ignoring for five years. Now it''s front and centre in every quarterly review.',
  'published',
  2
),
(
  'Dr. Priya Sharma',
  'GP and Wellness Educator',
  'What separates Richard from other coaches is the architectural rigour. Every session had a clear output — a drawing, a decision, a commitment. By week eight I had a working blueprint for transitioning from clinical practice to education.',
  'published',
  3
);

insert into leads (name, email, interest_area, source, status) values
(
  'Demo Visitor',
  'demo@example.com',
  'Life Design',
  'enquiry',
  'new'
);