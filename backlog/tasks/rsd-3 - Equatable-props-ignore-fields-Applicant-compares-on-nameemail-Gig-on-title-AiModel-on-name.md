---
id: RSD-3
title: >-
  Equatable props ignore fields: Applicant compares on name+email, Gig on title,
  AiModel on name
status: Done
assignee: []
created_date: '2026-12-31T17:27:04Z'
updated_date: '2026-12-31T19:27:37Z'
field_updated_at:
  status: '2026-12-31T19:26:56.819Z'
  content: '2026-12-31T19:27:37.238Z'
labels: []
dependencies: []
type: bug
ordinal: 3000
workflow_history:
  - at: '2026-12-31T17:27:05Z'
    status: To Do
  - at: '2026-12-31T19:26:56Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Three classes carry an Equatable `props` list that covers only part of their state, so instances with different data compare equal: lib/src/business/applicant.dart:72 -> `[name, email]` (ignores preferredName, address, phone, linkedin, github, portfolio, gigs, assets); lib/src/business/gig.dart:47 -> `[title]` (ignores concern, location, dates, achievements); lib/src/aigen/ai_model.dart:37 -> `[name]` (ignores isDefault, settings). A unit test that constructs two Applicants differing only in gigs currently passes `equals`. Extend each `props` to every stored field.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Applicant.props covers every field declared on Applicant
- [x] #2 Gig.props covers every field declared on Gig
- [x] #3 AiModel.props covers every field declared on AiModel
- [x] #4 tests show two instances differing only in a previously-ignored field are not equal
- [x] #5 `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Applicant.props now lists all 10 fields (was name, email); Gig.props all 5 (was title); AiModel.props all 3 (was name). Sweep of the other Equatable classes found no other partial list: AiProvider, Config, Concern, Address, Tags and the handles each list every field they declare; Document subclasses exclude the shared createdAt/updatedAt by design (RSD-4 carries the Application timestamp decision). New tests: test/src/entities/applicant_test.dart, test/src/entities/gig_test.dart, test/src/aigen/ai_model_test.dart.
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
created: 2026-12-31T19:26:56Z

---

RSD-3 fixed in 5549780. Gate: dart format --output=none --set-exit-if-changed lib test -> 0 changed; dart analyze --fatal-infos --fatal-warnings -> No issues found!; dart test -> 46 passed (was 25). Closed 2026-12-31.

---

created: 2026-12-31T19:27:37Z

---

Correction: the fix commit was rebased onto origin/main (c8273d5) before the push, so it is 80e2fde, not 5549780. Close commit 66c386c. Re-ran the gates on the rebased tree: dart run melos run analyze -> No issues found!; dart run melos run test -> 46 passed.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Applicant, Gig and AiModel props now cover every stored field; 21 new equality tests (46 total), analyze clean, format 0 changed. Repo has publish_to: none and no release channel, so origin/main is the artifact.
<!-- SECTION:FINAL_SUMMARY:END -->
