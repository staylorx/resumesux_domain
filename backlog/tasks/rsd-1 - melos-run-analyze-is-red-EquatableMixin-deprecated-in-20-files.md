---
id: RSD-1
title: 'melos run analyze is red: EquatableMixin deprecated in 20 files'
status: Done
assignee: []
created_date: '2026-12-31T17:27:04Z'
updated_date: '2026-12-31T17:31:56Z'
field_updated_at:
  content: '2026-12-31T17:31:56.071Z'
  status: '2026-12-31T17:31:56.071Z'
labels: []
dependencies: []
type: bug
ordinal: 1000
workflow_history:
  - at: '2026-12-31T17:27:04Z'
    status: To Do
  - at: '2026-12-31T17:31:56Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Measured 2026-12-31 at 02ddf15: `dart analyze --fatal-infos --fatal-warnings` exits 1 with 20 `deprecated_member_use` infos, one in every file that mixes in `EquatableMixin` (equatable 2.0.7 deprecates it: use `Equatable` as a mixin instead). `dart test` is green (22 tests). The repo gate is red before any other work can claim 'gates green', so fix this first. Replace `with EquatableMixin` with `with Equatable` (or `extends Equatable`) and keep the existing `props` lists as they are; this card is the deprecation only, not the props audit.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 `dart analyze --fatal-infos --fatal-warnings` exits 0 with no issues (was 20 deprecated_member_use infos at 02ddf15)
- [x] #2 no `EquatableMixin` reference remains under lib/
- [x] #3 `dart test` passes all existing tests unchanged
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Replaced `with EquatableMixin` with `with Equatable` in all 20 classes; `props` lists untouched. equatable 2.1.0 (resolved from ^2.0.7) deprecates EquatableMixin in favor of Equatable-used-as-mixin.
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: hermes-job-card-t_696dccbf
created: 2026-12-31T17:31:55Z

---

RSD-1 fixed in 0ca08d2 (worker card-t_696dccbf). 20 lib files changed (one line each). Gate on tree: `dart analyze --fatal-infos --fatal-warnings` -> No issues found! (exit 0); `dart test` -> 22 passed; `dart format --output=none --set-exit-if-changed lib test` -> 0 changed. No EquatableMixin remains under lib/.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
EquatableMixin replaced with Equatable in 20 lib files; analyze/test/format green (0ca08d2).
<!-- SECTION:FINAL_SUMMARY:END -->
