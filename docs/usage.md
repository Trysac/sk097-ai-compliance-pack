# Usage

Not legal advice.

## Profile format

A markdown file with one `field: value` line per field. Required fields: name, purpose, users, models, data,
personal_data, vendors, country, eu_market, role, owner, review_date. Write `none` when a field does not apply.

## Command

```
sh skill/ai-compliance-pack/scripts/profile-check.sh <profile.md>
```

The script takes the path as its only argument, reads only that file and prints one line per finding.

## Exit codes

0 clean, 1 findings (including an empty file), 2 usage or unreadable file.

## Fixtures

`tests/fixtures/` has a complete profile, a profile with an empty field, two profiles with a seeded
contradiction (personal data declared absent while the data field names customer email; no vendors while the
model is a hosted API) and an empty file. All values are fictional and inert.

## Related

The component skills (classification, DPIA, AI-BOM, ISO 42001 evidence, team policy) are separate products;
the paid pack vendors them at a pinned version.
