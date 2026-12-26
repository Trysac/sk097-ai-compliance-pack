# sk097 ai-compliance-pack

One system profile feeds five AI compliance deliverables, so role, data and vendors never contradict each other.

**Not legal advice.** Every report this pack produces says so. Use it on your own systems only.

## What is in this repo

The free lite part (MIT): the orchestrator skill, the system profile template, a POSIX sh check for empty
fields and contradictions, tests and the process log. The paid pack holds the pro orchestrator, the five
pro component skills pinned to a version, the report template and an integrated sample.

## The five skills

| Skill | What it produces | Price (USD) |
|---|---|---|
| eu-ai-act-classification-dossier | role, risk category, obligations | 15 |
| dpia-privacy-by-design | data protection impact assessment | 12 |
| ai-bom-system-card | inventory of models, data, vendors | 9 |
| iso42001-evidence-pack | policy, scope, evidence register | 12 |
| ai-usage-policy-provenance | team AI policy and traceability | 7 |

Separate total: USD 55. Bundle: USD 45.

## Install

Copy `skill/ai-compliance-pack/` into your agent skills folder. The folder name must stay `ai-compliance-pack`.
The script needs only a POSIX shell.

This skill is only a router: it decides which reviews apply and in what order, and holds none of their rules.
Install the skills it calls, each from its own repository:

- [eu-ai-act-classification-dossier](https://github.com/Trysac/sk051-eu-ai-act-classification-dossier)
- [dpia-privacy-by-design](https://github.com/Trysac/sk053-dpia-privacy-by-design)
- [ai-bom-system-card](https://github.com/Trysac/sk056-ai-bom-system-card)
- [iso42001-evidence-pack](https://github.com/Trysac/sk055-iso42001-evidence-pack)
- [ai-usage-policy-provenance](https://github.com/Trysac/sk058-ai-usage-policy-provenance)

## Usage

1. Copy `skill/ai-compliance-pack/templates/system-profile.md` and fill every field.
2. Check it:

```
sh skill/ai-compliance-pack/scripts/profile-check.sh my-profile.md
```

Example output:

```
my-profile.md: empty or missing field: owner
```

3. Ask your agent to follow the skill flow and route to the component skills.

Run the repo tests with `sh scripts/check.sh`.

## Exit codes

- 0 profile clean
- 1 empty field or contradiction found
- 2 usage or input error

## More

- [docs/usage.md](docs/usage.md)
- [docs/rules.md](docs/rules.md)
- [docs/process-log.md](docs/process-log.md)
- [skill/ai-compliance-pack/SKILL.md](skill/ai-compliance-pack/SKILL.md)

License: MIT. Docs only, no compiled code.
