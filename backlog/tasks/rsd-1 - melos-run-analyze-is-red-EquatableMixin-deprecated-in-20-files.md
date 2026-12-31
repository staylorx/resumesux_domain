---
id: RSD-1
title: 'melos run analyze is red: EquatableMixin deprecated in 20 files'
status: To Do
assignee: []
created_date: '2026-12-31T17:27:04Z'
labels: []
dependencies: []
type: bug
ordinal: 1000
workflow_history:
  - at: '2026-12-31T17:27:04Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Measured 2026-12-31 at 02ddf15: `dart analyze --fatal-infos --fatal-warnings` exits 1 with 20 `deprecated_member_use` infos, one in every file that mixes in `EquatableMixin` (equatable 2.0.7 deprecates it: use `Equatable` as a mixin instead). `dart test` is green (22 tests). The repo gate is red before any other work can claim 'gates green', so fix this first. Replace `with EquatableMixin` with `with Equatable` (or `extends Equatable`) and keep the existing `props` lists as they are; this card is the deprecation only, not the props audit.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 `dart analyze --fatal-infos --fatal-warnings` exits 0 with no issues (was 20 deprecated_member_use infos at 02ddf15)
- [ ] #2 no `EquatableMixin` reference remains under lib/
- [ ] #3 `dart test` passes all existing tests unchanged
<!-- AC:END -->
