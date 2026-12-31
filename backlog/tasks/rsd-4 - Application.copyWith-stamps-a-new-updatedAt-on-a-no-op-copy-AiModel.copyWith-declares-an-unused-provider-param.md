---
id: RSD-4
title: >-
  Application.copyWith() stamps a new updatedAt on a no-op copy;
  AiModel.copyWith declares an unused provider param
status: Done
assignee: []
created_date: '2026-12-31T17:27:05Z'
updated_date: '2026-12-31T20:26:48Z'
field_updated_at:
  content: '2026-12-31T20:26:48.832Z'
  status: '2026-12-31T20:26:48.832Z'
labels: []
dependencies: []
type: bug
ordinal: 4000
workflow_history:
  - at: '2026-12-31T17:27:05Z'
    status: To Do
  - at: '2026-12-31T20:26:48Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Two real defects in `copyWith`: lib/src/business/application.dart:62 builds `updatedAt: updatedAt ?? DateTime.now()`, so a no-op `copyWith()` stamps a fresh timestamp instead of preserving `this.updatedAt` (the passed param IS honoured). Measured 2026-12-31: two identically built Applications compare unequal because `Application.props` includes createdAt/updatedAt, which default to DateTime.now() (`Application(...) == Application(...).copyWith()` probed false). The Document subclasses deliberately exclude their timestamps from props - decide that for Application too. lib/src/aigen/ai_model.dart:24 `AiModel.copyWith` declares `AiProvider? provider` and never uses it (AiModel has no provider field).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 a no-op Application.copyWith() preserves createdAt and updatedAt (a passed updatedAt is still honoured)
- [x] #2 Application equality is decided deliberately and documented (timestamps included or excluded, with the reason)
- [x] #3 AiModel.copyWith no longer declares an unused provider parameter
- [x] #4 tests cover both classes; `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Scope overlap (RSD-2, e5df881): the unused AiProvider? provider param of AiModel.copyWith and ai_model.dart's import of ai_provider.dart were removed there to make the new dart_arch_test cycle gate green. Remaining on this card: Application.copyWith updatedAt default and the timestamp/props decision.

Application.copyWith() now preserves createdAt and updatedAt unless passed explicitly (no-op copy no longer calls DateTime.now()). Application.props excludes createdAt/updatedAt — provenance metadata, not identity — matching the Document subclasses, with the reason documented on props. AiModel.copyWith's unused AiProvider? provider param was already removed in e5df881 (RSD-2); added a no-op copyWith test. New tests: test/src/entities/application_test.dart (5 tests), test/src/aigen/ai_model_test.dart (+1).
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: hermes1-job-card-t_805a43e8
created: 2026-12-31T20:26:47Z

---

RSD-4 fixed in e1e2ffc. Gate: dart format --output=none --set-exit-if-changed . -> 0 changed; dart run melos run analyze -> No issues found!; dart run melos run test -> 52 passed (was 46). Closed 2026-12-31.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Application.copyWith preserves timestamps on a no-op copy; Application equality excludes createdAt/updatedAt (documented, matching Document subclasses); AiModel.copyWith unused provider param was already gone from e5df881. 6 new tests (52 total), analyze clean, format 0 changed. Repo has publish_to: none and no release channel, so origin/main is the artifact.
<!-- SECTION:FINAL_SUMMARY:END -->
