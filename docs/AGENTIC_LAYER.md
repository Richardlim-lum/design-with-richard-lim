# Agentic Layer — Design With Richard Lim

## Risk Classification
| Risk | Definition | Approval |
|---|---|---|
| Low | Read, summarise, tag, score | Auto |
| Medium | Create draft, update status | Light approval |
| High | Send message to lead, publish content | Named approval |
| Critical | Delete content, bulk-export leads | Human-only |

## Named Tools (v1 and later)
| Tool | Risk | v1? |
|---|---|---|
| `tag_content_item` | Low | Later |
| `score_lead` | Low | v1 (rule-based) |
| `draft_seo_meta` | Low | Later |
| `set_content_status` | Medium | Later |
| `send_enquiry_reply_draft` | High | Later |
| `delete_content_item` | Critical | Human-only, always |
| `export_leads_csv` | High | Later |

## Audit Log Fields (every action)
```
action, entity_type, entity_id, user_id, payload (before/after), risk_level, created_at
```

## Approval Flow (Medium / High)
Draft → Richard reviews in admin → Approve → Execute → Audit log written.

## v1 Scope
Only `score_lead` (rule-based, no LLM). All other tools are later-phase. No agent sends a message or publishes content without Richard clicking a button.

## Security Constraint
Agent inherits the current session's permissions. An unauthenticated session has no agent access. `run_any` / `send_any` are never exposed.
