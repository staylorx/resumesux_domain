---
id: RSD-5
title: 'Only Concern is unit tested: 22 source files, one test file'
status: Done
assignee: []
created_date: '2026-12-31T17:27:05Z'
updated_date: '2026-12-31T21:30:16Z'
field_updated_at:
  content: '2026-12-31T21:30:16.960Z'
  status: '2026-12-31T21:30:16.960Z'
labels: []
dependencies: []
type: enhancement
ordinal: 5000
workflow_history:
  - at: '2026-12-31T17:27:05Z'
    status: To Do
  - at: '2026-12-31T21:30:16Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
test/src/entities/concern_test.dart (22 tests, all for Concern) is the only test file in the repo, and it sits under entities/ while the class lives at lib/src/value_objects/concern.dart. Untested: Applicant, Application, Asset, Gig, JobReq, Document/Resume/CoverLetter/Feedback/AiResponse, Config, AiProvider, AiModel, Address, Tags, the five handles and their WithHandle wrappers, FolderField. Add unit tests per public type (construction defaults, equality, copyWith) and place each test beside the layer it covers.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 every public class exported by lib/resumesux_domain.dart has at least one test covering construction, equality and copyWith
- [x] #2 concern_test.dart sits under a path mirroring lib/src/value_objects/
- [x] #3 `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Every public type exported by lib/resumesux_domain.dart now has a unit test covering construction defaults, equality and copyWith where the type declares them: Config, Asset, JobReq, Document/Resume/CoverLetter/Feedback/AiResponse, AiProvider/AiModel/AiResponse, Address, Tags, Concern, the five handles and their WithHandle wrappers, and the FolderField enum. Test paths mirror lib/src/ (test/src/business, docs, aigen, value_objects, value_objects/handles, config, enums); concern_test.dart moved from test/src/entities/ to test/src/value_objects/ and the existing applicant/application/gig tests moved to test/src/business/. Gate: dart format --output=none --set-exit-if-changed . -> 0 changed; dart run melos run analyze -> No issues found!; dart run melos run test -> 158 passed (was 52).
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: hermes1-job-card-t_be9692f2
created: 2026-12-31T21:30:12Z

---

RSD-5 tests landed in 7150edb. Gate: dart format --output=none --set-exit-if-changed . -> 0 changed; dart run melos run analyze -> No issues found!; dart run melos run test -> 158 passed (was 52). Closed 2026-12-31.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
All public types exported by the barrel have unit tests for construction defaults, equality and copyWith where declared, and test paths now mirror lib/src/ (concern_test.dart under value_objects/). 158 tests pass (was 52), analyze clean, format 0 changed. publish_to: none and no release channel, so origin/main is the artifact.
<!-- SECTION:FINAL_SUMMARY:END -->
