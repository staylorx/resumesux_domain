---
id: RSD-7
title: CHANGELOG top entry is 1.1.0 while pubspec.yaml says version 1.0.0
status: To Do
assignee: []
created_date: '2026-12-31T17:27:06Z'
labels: []
dependencies: []
type: chore
ordinal: 7000
workflow_history:
  - at: '2026-12-31T17:27:06Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
CHANGELOG.md opens with `## 1.1.0` ('Big refactor') while pubspec.yaml declares `version: 1.0.0`; there is no tag or release for 1.1.0. Decide which is the truth and make them agree - bump pubspec to 1.1.0 (resumesux_application consumes this repo as an unpinned git dependency, its RSUX-4) or correct the changelog heading and name the version the refactor actually is.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 CHANGELOG.md's top entry and pubspec.yaml version agree
- [ ] #2 the chosen version's origin is stated in the changelog entry
- [ ] #3 `dart analyze` and `dart test` green
<!-- AC:END -->
