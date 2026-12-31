---
id: RSD-3
title: >-
  Equatable props ignore fields: Applicant compares on name+email, Gig on title,
  AiModel on name
status: To Do
assignee: []
created_date: '2026-12-31T17:27:04Z'
labels: []
dependencies: []
type: bug
ordinal: 3000
workflow_history:
  - at: '2026-12-31T17:27:05Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Three classes carry an Equatable `props` list that covers only part of their state, so instances with different data compare equal: lib/src/business/applicant.dart:72 -> `[name, email]` (ignores preferredName, address, phone, linkedin, github, portfolio, gigs, assets); lib/src/business/gig.dart:47 -> `[title]` (ignores concern, location, dates, achievements); lib/src/aigen/ai_model.dart:37 -> `[name]` (ignores isDefault, settings). A unit test that constructs two Applicants differing only in gigs currently passes `equals`. Extend each `props` to every stored field.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Applicant.props covers every field declared on Applicant
- [ ] #2 Gig.props covers every field declared on Gig
- [ ] #3 AiModel.props covers every field declared on AiModel
- [ ] #4 tests show two instances differing only in a previously-ignored field are not equal
- [ ] #5 `dart analyze` and `dart test` green
<!-- AC:END -->
