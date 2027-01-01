---
id: RSD-8
title: >-
  memory-bank/ describes a package that is not in this repo (usecases, Sembast
  data layer, integration tests)
status: Done
assignee: []
created_date: '2026-12-31T17:27:06Z'
updated_date: '2027-01-01T00:33:12Z'
field_updated_at:
  content: '2027-01-01T00:33:12.061Z'
  status: '2027-01-01T00:33:12.061Z'
labels: []
dependencies: []
modified_files:
  - memory-bank/activeContext.md
  - memory-bank/decisionLog.md
  - memory-bank/productContext.md
  - memory-bank/progress.md
  - memory-bank/systemPatterns.md
  - test/memory_bank_contract_test.dart
  - CHANGELOG.md
type: docs
ordinal: 8000
workflow_history:
  - at: '2026-12-31T17:27:07Z'
    status: To Do
  - at: '2027-01-01T00:33:12Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
memory-bank/{activeContext,decisionLog,productContext,progress,systemPatterns}.md describe use cases, repositories, adapters, a Sembast data layer, AI service integration and integration tests, and decisionLog cites files such as generate_application_usecase.dart and jobreq_repository_impl.dart. None of that exists here: this repo is 22 files under lib/src (918 lines) of domain entities, value objects and enums plus one test file. Either delete memory-bank/ (git rm) or rewrite it to describe files that are actually in the repo.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 each memory-bank file is either removed or rewritten to describe only files present under lib/ and test/
- [x] #2 no memory-bank entry names a path that does not exist in the repo
- [x] #3 `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Rewrote all five memory-bank files against the domain-only package that is in this repo (22 libraries under lib/src/ plus lib/resumesux_domain.dart, unit tests mirroring lib/src/, two contract gates). Removed every reference to use cases, repositories, a Sembast data layer, AI service integration and integration tests, none of which exist here. Added test/memory_bank_contract_test.dart so every path named in memory-bank/ must resolve in the repo.
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: hermes1-job-card-t_3dcc12ed
created: 2027-01-01T00:33:10Z

---

Fixed in b933f73: memory-bank/{activeContext,decisionLog,productContext,progress,systemPatterns}.md rewritten to describe only files under lib/ and test/; new test/memory_bank_contract_test.dart rejects any path claim that does not resolve. Gate: dart format --output=none --set-exit-if-changed . -> 0 changed; dart run melos run analyze -> No issues found!; dart run melos run test -> 163 passed. Closed 2026-12-31.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
memory-bank/ rewritten to describe the actual domain-only package; no entry names a path absent from the repo, enforced by test/memory_bank_contract_test.dart. Gate green: format 0 changed, analyze clean, 163 tests passed. Pure Dart package with publish_to: none and no release channel, so origin/main is the artifact.
<!-- SECTION:FINAL_SUMMARY:END -->
