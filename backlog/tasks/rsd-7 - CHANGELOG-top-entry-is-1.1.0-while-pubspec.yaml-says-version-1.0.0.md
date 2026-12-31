---
id: RSD-7
title: CHANGELOG top entry is 1.1.0 while pubspec.yaml says version 1.0.0
status: Done
assignee: []
created_date: '2026-12-31T17:27:06Z'
updated_date: '2026-12-31T23:33:19Z'
field_updated_at:
  status: '2026-12-31T23:33:18.823Z'
  content: '2026-12-31T23:33:19.781Z'
labels: []
dependencies: []
modified_files:
  - pubspec.yaml
  - CHANGELOG.md
type: chore
ordinal: 7000
workflow_history:
  - at: '2026-12-31T17:27:06Z'
    status: To Do
  - at: '2026-12-31T23:33:18Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
CHANGELOG.md opens with `## 1.1.0` ('Big refactor') while pubspec.yaml declares `version: 1.0.0`; there is no tag or release for 1.1.0. Decide which is the truth and make them agree - bump pubspec to 1.1.0 (resumesux_application consumes this repo as an unpinned git dependency, its RSUX-4) or correct the changelog heading and name the version the refactor actually is.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 CHANGELOG.md's top entry and pubspec.yaml version agree
- [x] #2 the chosen version's origin is stated in the changelog entry
- [x] #3 `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
CHANGELOG.md's top versioned entry (1.1.0) is the truth and pubspec.yaml now declares `version: 1.1.0`. History: 3084178 (2026-01-11) added `## 1.1.0` / `- Big refactor` and bumped pubspec 1.0.2 -> 1.1.0 in the same commit; 1.1.1 (d731d2c) and 1.1.2 (a1d61f7) followed. The 2026-02-20 domain-only rewrite (6f4179d) reset pubspec to 1.0.0 while leaving CHANGELOG unchanged — that reset is the mismatch. The 1.1.0 entry now states its origin and the restored version. `publish_to: none`, no tag exists, consumers pin a commit SHA (resumesux_application RSUX-4), so no release artifact or pin changed.
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: hermes1-job-card-t_443805d9
created: 2026-12-31T23:33:17Z

---

Fixed in 7c8bb84: pubspec.yaml `version: 1.0.0` -> `1.1.0`; CHANGELOG.md 1.1.0 entry records the version origin (3084178 heading+bump, 1.1.1 d731d2c, 1.1.2 a1d61f7, 6f4179d reset to 1.0.0). Gate: dart format --output=none --set-exit-if-changed . -> 0 changed; dart run melos run analyze -> No issues found!; dart run melos run test -> 161 passed. Closed 2026-12-31.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
CHANGELOG.md's top entry (1.1.0) and pubspec.yaml now agree at 1.1.0; the entry states the version's origin (3084178 set both; 6f4179d reset pubspec to 1.0.0). Gate green: format 0 changed, analyze clean, 161 tests passed. publish_to: none and no release channel, so origin/main is the artifact.
<!-- SECTION:FINAL_SUMMARY:END -->
