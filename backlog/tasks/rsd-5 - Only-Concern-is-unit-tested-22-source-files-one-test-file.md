---
id: RSD-5
title: 'Only Concern is unit tested: 22 source files, one test file'
status: To Do
assignee: []
created_date: '2026-12-31T17:27:05Z'
labels: []
dependencies: []
type: enhancement
ordinal: 5000
workflow_history:
  - at: '2026-12-31T17:27:05Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
test/src/entities/concern_test.dart (22 tests, all for Concern) is the only test file in the repo, and it sits under entities/ while the class lives at lib/src/value_objects/concern.dart. Untested: Applicant, Application, Asset, Gig, JobReq, Document/Resume/CoverLetter/Feedback/AiResponse, Config, AiProvider, AiModel, Address, Tags, the five handles and their WithHandle wrappers, FolderField. Add unit tests per public type (construction defaults, equality, copyWith) and place each test beside the layer it covers.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 every public class exported by lib/resumesux_domain.dart has at least one test covering construction, equality and copyWith
- [ ] #2 concern_test.dart sits under a path mirroring lib/src/value_objects/
- [ ] #3 `dart analyze` and `dart test` green
<!-- AC:END -->
