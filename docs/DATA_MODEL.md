# Data Model — Design With Richard Lim

## content_items
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | gen_random_uuid() |
| user_id | uuid | nullable, owner-scoped at lock-down |
| created_at | timestamptz | default now() |
| title | text | required |
| slug | text | unique, URL-safe |
| body | text | rich text (HTML) |
| excerpt | text | summary for cards |
| content_type | text | article / framework / resource |
| category | text | Life Design / Career / Wealth / Business / Health / Legacy |
| status | text | draft / published |
| cover_image_url | text | Supabase Storage URL |
| file_url | text | PDF download URL (resources) |
| unlock_email_required | boolean | default false |
| published_at | timestamptz | set on first publish |
| seo_title | text | |
| seo_description | text | |
| ai_tags | text | **AI field** |
| ai_tags_source | text | e.g. 'gpt-4o' |
| ai_tags_confidence | numeric | 0–1 |
| ai_tags_review_status | text | unreviewed / approved / rejected |

## programmes
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid | nullable |
| created_at | timestamptz | |
| title | text | |
| slug | text | unique |
| description | text | |
| programme_type | text | masterclass / workshop / coaching / course |
| status | text | draft / published |
| event_date | timestamptz | nullable for ongoing |
| cover_image_url | text | |
| price_display | text | e.g. 'By application' |

## leads
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid | nullable |
| created_at | timestamptz | |
| name | text | |
| email | text | required |
| message | text | |
| interest_area | text | Life Design / Career / Wealth / Business / Health / Legacy |
| source | text | enquiry / download / event |
| programme_id | uuid | FK → programmes (nullable) |
| content_item_id | uuid | FK → content_items (nullable) |
| status | text | new / contacted / converted |
| ai_interest_score | numeric | **AI field** 0–100 |
| ai_interest_score_source | text | |
| ai_interest_score_confidence | numeric | |
| ai_interest_score_review_status | text | default 'unreviewed' |

## testimonials
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid | nullable |
| created_at | timestamptz | |
| author_name | text | |
| author_role | text | |
| body | text | |
| status | text | draft / published |
| programme_id | uuid | nullable FK |
| sort_order | integer | display ordering |

## audit_logs
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid | nullable pre-auth |
| created_at | timestamptz | |
| action | text | e.g. content_published, lead_created |
| entity_type | text | content_items / leads / etc. |
| entity_id | uuid | |
| payload | jsonb | changed fields snapshot |
| risk_level | text | low / medium / high / critical |

## RLS
- All tables: v1 permissive read+write for demo.
- Sprint 4 replaces write policies with `auth.uid() = user_id`; leads and audit_logs read restricted to admin session.
