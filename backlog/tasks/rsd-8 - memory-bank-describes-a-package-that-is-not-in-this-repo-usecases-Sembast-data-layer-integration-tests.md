---
id: RSD-8
title: >-
  memory-bank/ describes a package that is not in this repo (usecases, Sembast
  data layer, integration tests)
status: To Do
assignee: []
created_date: '2026-12-31T17:27:06Z'
labels: []
dependencies: []
type: docs
ordinal: 8000
workflow_history:
  - at: '2026-12-31T17:27:07Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
memory-bank/{activeContext,decisionLog,productContext,progress,systemPatterns}.md describe use cases, repositories, adapters, a Sembast data layer, AI service integration and integration tests, and decisionLog cites files such as generate_application_usecase.dart and jobreq_repository_impl.dart. None of that exists here: this repo is 22 files under lib/src (918 lines) of domain entities, value objects and enums plus one test file. Either delete memory-bank/ (git rm) or rewrite it to describe files that are actually in the repo.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 each memory-bank file is either removed or rewritten to describe only files present under lib/ and test/
- [ ] #2 no memory-bank entry names a path that does not exist in the repo
- [ ] #3 `dart analyze` and `dart test` green
<!-- AC:END -->
