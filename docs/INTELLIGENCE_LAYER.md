# Intelligence Layer — Design With Richard Lim

## Messy Inputs
- Free-text article body (varying length, no consistent tags)
- Lead enquiry message (intent buried in natural language)
- Programme description copy (unstructured)

## Auto-Structure Schema (AI output stored per row)
```json
{
  "field": "ai_tags",
  "value": "life-design, wealth, career-transition",
  "source": "gpt-4o",
  "confidence": 0.87,
  "review_status": "unreviewed"
}
```
```json
{
  "field": "ai_interest_score",
  "value": 74,
  "source": "rule+gpt-4o",
  "confidence": 0.72,
  "review_status": "unreviewed"
}
```

## Events to Track
- Content published
- Resource downloaded (email captured)
- Enquiry submitted
- Lead status changed

## Scoring Rules (rule-based v1, AI-assisted later)
| Signal | Points |
|---|---|
| Submitted enquiry message > 50 words | +20 |
| Interest area = Coaching | +20 |
| Downloaded a resource | +10 |
| Registered for an event | +15 |
| Source = referral | +10 |

Score stored in `ai_interest_score`. In v1 this is computed by a server function with no LLM. LLM enrichment added in a later sprint.

## What Gets Ranked
- Leads by interest score (admin sees hottest leads first)
- Content items by published_at (latest first on public site)

## v1 vs Later
**v1:** rule-based lead scoring, no LLM calls.  
**Later:** GPT-4o auto-tags content on publish; enriches lead intent from message text; suggests SEO meta; flags low-confidence tags for Richard's review.
