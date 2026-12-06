---
name: ai-compliance-pack
description: "Orchestrates AI compliance work: EU AI Act classification, DPIA, AI-BOM and system card, ISO 42001 evidence and team AI usage policy, from one shared system profile. Use before audits or enterprise sales."
metadata:
  version: "1.0.0"
---

# AI compliance pack (lite orchestrator)

Not legal advice. Every report this skill helps produce must say so.

## When to use

Use it when asked to prepare AI compliance for a system, answer a customer questionnaire, or run a review before an audit. Use it on your own systems only.

## When NOT to use

- Legal advice or a final determination: the pack collects evidence; counsel decides.
- One framework only: call eu-ai-act-classification-dossier, dpia-privacy-by-design or iso42001-evidence-pack directly.
- SOC 2 preparation: use soc2-evidence-map.
- NIST AI RMF questionnaires: use nist-ai-rmf-control-map.
- No system profile yet: the routes share one profile; write it first.

## Agent flow

1. Build the common system profile from `templates/system-profile.md`: purpose, users, models, data, vendors, country, role. Ask the user for each missing value; never invent one.
2. Run `sh scripts/profile-check.sh <profile.md>`. Stop and fix every empty field or contradiction it prints before going on.
3. Route to the component skills, in this order, always passing the same profile:
   - `ai-bom-system-card` for the inventory that the others reuse.
   - `eu-ai-act-classification-dossier` for role and risk level.
   - `dpia-privacy-by-design` only when `personal_data` is yes; reuse data and vendors from the inventory.
   - `iso42001-evidence-pack` for policy, scope and evidence of the management system.
   - `ai-usage-policy-provenance` for the team policy.
4. Cross-check the deliverables: role, data and vendors must agree across all of them. List every mismatch.
5. Write one consolidated report: system profile, classification verdict, obligations and evidence matrix (exists, partial, missing), privacy risks and measures, inventory summary, contradictions, closing plan with owners, and the notice that this is not legal advice.

The component skills are separate products. This lite skill only holds the profile and the check; the full orchestrator and the five component skills are in the paid pack.

## Output format

The script prints one line per finding as `<file>: <message>`, or `<file>: profile ok`.

## Exit codes

0 clean, 1 findings, 2 usage or input error.

## Limits

It checks that fields are filled and that a few fields agree. It does not judge legal merit. It reads only the file you pass and never uses the network.
