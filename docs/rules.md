# Rules

Not legal advice. The check has three rules.

## R01 empty field

Severity: error. Detects a required field that is missing or has no value. Why: every deliverable reads the
same profile, so a gap spreads into all of them. Bad: `owner:`. Good: `owner: Head of Support`. Fix: fill it, or write `none`.

## R02 data contradiction

Severity: error. Detects `personal_data: no` while `data` mentions personal, email, customer, patient or
employee data. Why: the DPIA would be skipped while the data inventory says otherwise. Fix: set
`personal_data: yes` or correct the data field.

## R03 vendor contradiction

Severity: error. Detects `vendors: none` while `models` names an API, a hosted or a SaaS model. Why: a hosted
model is a vendor and must appear in the inventory. Fix: list the vendor.
