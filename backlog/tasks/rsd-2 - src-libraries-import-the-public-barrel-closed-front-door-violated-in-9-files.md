---
id: RSD-2
title: >-
  src/ libraries import the public barrel (closed front door violated in 9
  files)
status: Done
assignee: []
created_date: '2026-12-31T17:27:04Z'
updated_date: '2026-12-31T18:21:54Z'
field_updated_at:
  status: '2026-12-31T18:21:54.498Z'
  content: '2026-12-31T18:21:54.498Z'
labels: []
dependencies: []
type: task
ordinal: 2000
workflow_history:
  - at: '2026-12-31T17:27:04Z'
    status: To Do
  - at: '2026-12-31T18:21:54Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Nine libraries under lib/src import the package barrel `package:resumesux_domain/resumesux_domain.dart` instead of their siblings: lib/src/business/{applicant,asset,gig,job_req}.dart and all five lib/src/value_objects/handles/*_handle.dart. The sibling repo resumesux_application treats the front door as closed (its AGENTS.md: no src/ library may import the barrel; `test/architecture_test.dart` enforces it with `dart_arch_test`). Replace those 9 imports with relative imports and add a boundary test so the pattern cannot come back.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 no file under lib/src imports package:resumesux_domain/resumesux_domain.dart (grep returns nothing)
- [x] #2 a test under test/ fails if a lib/src library imports the barrel
- [x] #3 `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
9 src imports replaced with relative imports (business/{applicant,asset,gig,job_req}, value_objects/handles/*). Added dev_dependency dart_arch_test ^0.3.1 (# MIT) and test/architecture_test.dart (bible §2.9, Topology C): populated-graph guard (>=20 lib/src libraries), shouldBeFreeOfCycles(allFiles()), shouldNotDependOn(filesMatching('src/**'), filesMatching('resumesux_domain.dart')). The cycle check was red on the first run because ai_model.dart imported ai_provider.dart only for the unused AiProvider? provider param of AiModel.copyWith; that import+param were removed (the param half of RSD-4).
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
created: 2026-12-31T18:21:54Z

---

RSD-2 fixed in e5df881. Gate: dart analyze --fatal-infos --fatal-warnings -> No issues found!; dart test -> 25 passed (was 22); dart format --output=none --set-exit-if-changed lib test -> 0 changed. Bite-tested: re-planting the barrel import in lib/src/value_objects/tags.dart failed the front-door test, reverted. Closed 2026-12-31.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Front door closed in 9 lib/src files; dart_arch_test boundary gate added; analyze clean, 25 tests pass (22 Concern + 3 architecture), format 0 changed.
<!-- SECTION:FINAL_SUMMARY:END -->
