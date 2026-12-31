---
id: RSD-4
title: >-
  Application.copyWith() stamps a new updatedAt on a no-op copy;
  AiModel.copyWith declares an unused provider param
status: To Do
assignee: []
created_date: '2026-12-31T17:27:05Z'
updated_date: '2026-12-31T18:21:55Z'
field_updated_at:
  content: '2026-12-31T18:21:55.306Z'
labels: []
dependencies: []
type: bug
ordinal: 4000
workflow_history:
  - at: '2026-12-31T17:27:05Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Two real defects in `copyWith`: lib/src/business/application.dart:62 builds `updatedAt: updatedAt ?? DateTime.now()`, so a no-op `copyWith()` stamps a fresh timestamp instead of preserving `this.updatedAt` (the passed param IS honoured). Measured 2026-12-31: two identically built Applications compare unequal because `Application.props` includes createdAt/updatedAt, which default to DateTime.now() (`Application(...) == Application(...).copyWith()` probed false). The Document subclasses deliberately exclude their timestamps from props - decide that for Application too. lib/src/aigen/ai_model.dart:24 `AiModel.copyWith` declares `AiProvider? provider` and never uses it (AiModel has no provider field).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 a no-op Application.copyWith() preserves createdAt and updatedAt (a passed updatedAt is still honoured)
- [ ] #2 Application equality is decided deliberately and documented (timestamps included or excluded, with the reason)
- [ ] #3 AiModel.copyWith no longer declares an unused provider parameter
- [ ] #4 tests cover both classes; `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Scope overlap (RSD-2, e5df881): the unused AiProvider? provider param of AiModel.copyWith and ai_model.dart's import of ai_provider.dart were removed there to make the new dart_arch_test cycle gate green. Remaining on this card: Application.copyWith updatedAt default and the timestamp/props decision.
<!-- SECTION:NOTES:END -->
